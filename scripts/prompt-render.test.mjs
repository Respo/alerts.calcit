import assert from 'node:assert/strict';
import test from 'node:test';
import { execFileSync } from 'node:child_process';
import { copyFile, mkdir, mkdtemp, readFile, rm, symlink } from 'node:fs/promises';
import { join, resolve } from 'node:path';
import { pathToFileURL } from 'node:url';
import * as c from '../js-out/calcit.core.mjs';
import { comp_prompt_modal, comp_prompt_modal_with, comp_modal_menu, comp_confirm_modal, comp_modal, comp_drawer, comp_alert_modal, use_alert_with, use_modal_with, use_modal_menu_with, use_drawer_with, TypedDrawerState$colonDrawerActions, read_state_cursor, read_prompt_event, legacy_truthy_$q_ } from '../js-out/respo-alerts.core.mjs';
import { comp_trigger } from '../js-out/respo-alerts.trigger.mjs';
import { make_string } from '../js-out/respo.render.html.mjs';
import { RespoEvent } from '../js-out/respo.schema.mjs';

const states = c.parse_cirru_edn('{} (:cursor $ [])');

test('overlay cursor decoding preserves mixed coordinates and checks custom state', () => {
  const cursor = c.parse_cirru_edn('[] :editor |prompt 2');
  const cursorKey = c.newTag('cursor');
  const withCursor = (value) => c._$n__$M_(cursorKey, value);
  assert.ok(c._$e_(read_state_cursor(withCursor(cursor)), cursor));
  assert.equal(read_state_cursor(c._$n__$M_()).length, 0);
  assert.equal(read_state_cursor(withCursor(null)).length, 0);
  assert.throws(() => read_state_cursor(withCursor(c._$L_(true))));
});

test('legacy prompt fields retain falsey fallback and canonical precedence', () => {
  const field = (event, name) => event[name];
  const read = (source) => read_prompt_event(c.parse_cirru_edn(source));
  for (const value of [null, undefined, false]) assert.equal(legacy_truthy_$q_(value), false);
  for (const value of [true, 0, '']) assert.equal(legacy_truthy_$q_(value), true);
  const unitEvent = read_prompt_event(c._$n__$M_(c.newTag('key-code'), undefined, c.newTag('keycode'), 13));
  assert.equal(field(unitEvent, 'keycode'), 13);
  for (const raw of ['nil', 'false']) {
    const event = read(`{} (:value ${raw}) (:key-code ${raw}) (:keycode 13)`);
    assert.equal(field(event, 'text'), '');
    assert.equal(field(event, 'keycode'), 13);
  }
  const zero = read('{} (:value |) (:key-code 0) (:keycode 13)');
  assert.equal(field(zero, 'text'), '');
  assert.equal(field(zero, 'keycode'), 0);
  assert.equal(field(read('{} (:key-code |invalid) (:keycode 13)'), 'keycode'), 0);
});

const respoEvent = (source, nativeEvent) => {
  const fields = c.parse_cirru_edn(source);
  const out = { __struct: 'respo.schema/RespoEvent' };
  for (const name of RespoEvent.fields) {
    const value = fields.get(c.newTag(name));
    const fallback = name === 'type' ? c.newTag('keydown')
      : name === 'event' || name === 'original-event' ? nativeEvent : null;
    out[name] = value == null ? fallback : value;
  }
  return Object.freeze(out);
};

test('canonical attached tests replay on native and generated JavaScript', async () => {
  const invoke = (snapshot, ...args) => execFileSync(process.env.CALCIT_BIN ?? 'calcit', [snapshot, ...args],
    { encoding: 'utf8', timeout: 60000, maxBuffer: 16 * 1024 * 1024,
      stdio: ['ignore', 'pipe', 'pipe'] });
  const canonical = resolve('calcit.cirru');
  const before = await readFile(canonical);
  const selected = JSON.parse(invoke(canonical, '--entry', 'demo', 'test', '--list', '--require-match', '--format', 'json'));
  assert.ok(selected.tests.length > 0, 'attached replay must not silently select zero tests');
  await mkdir('.calcit', { recursive: true });
  const directory = await mkdtemp(resolve('.calcit/alerts-attached-'));
  const snapshot = join(directory, 'calcit.cirru');
  try {
    await copyFile(canonical, snapshot);
    await copyFile('deps.cirru', join(directory, 'deps.cirru'));
    await mkdir(join(directory, '.calcit'));
    await symlink(resolve('.calcit/modules'), join(directory, '.calcit/modules'), 'dir');
    await symlink(resolve('node_modules'), join(directory, 'node_modules'), 'dir');
    invoke(snapshot, 'docs', 'agents', '--contract');
    // The app defaults to JS; native replay must not rewrite its ordinary js-out graph.
    const operations = [['config', 'set', '--entry', 'demo', 'mode', 'native']];
    const calls = [];
    const features = new Set();
    for (const [index, item] of selected.tests.entries()) {
      const separator = item.id.indexOf('#');
      const owner = item.id.slice(0, separator);
      const name = item.id.slice(separator + 1);
      const definition = JSON.parse(invoke(snapshot, 'query', 'def', owner, '--format', 'json')).data;
      const attached = definition.tests.find((item) => item.name === name);
      assert.ok(attached, `missing canonical AST for ${item.id}`);
      const target = `${owner.slice(0, owner.indexOf('/'))}/&calcit:test:replay-${index}`;
      const schemaMap = definition.schema?.[0] === '{}' ? definition.schema
        : definition.schema?.find?.((node) => Array.isArray(node) && node[0] === '{}');
      const ownerFeatures = schemaMap?.find((node) => node[0] === ':features')?.[1]?.slice(1) ?? [];
      if (item.id === 'respo-alerts.core/AlertPluginState:AlertActions#show-takes-optional-text' ||
          item.id === 'respo-alerts.core/ConfirmPluginState:ConfirmActions#single-dispatch-zero-argument-task-and-close' ||
          item.id === 'respo-alerts.core/ModalPluginState:ModalActions#preserves-dispatch-return-and-visibility' ||
          item.id === 'respo-alerts.core/PromptPluginNodeCursorState:PromptActions#stores-callback-across-render' ||
          item.id === 'respo-alerts.core/PromptPluginNodeCursorState:PromptActions#stateful-dispatch-for-plugins' ||
          item.id === 'respo-alerts.core/TypedAlertPluginState:AlertActions#typed-alert-dispatch' ||
          item.id === 'respo-alerts.core/TypedModalPluginState:ModalActions#preserves-return-and-extra-state') {
        ownerFeatures.push(':state');
      }
      if (item.id === 'respo-alerts.core/AlertPluginState:AlertActions#show-takes-optional-text' ||
          item.id === 'respo-alerts.core/ConfirmPluginState:ConfirmActions#single-dispatch-zero-argument-task-and-close' ||
          item.id === 'respo-alerts.core/ModalPluginState:ModalActions#preserves-dispatch-return-and-visibility' ||
          item.id === 'respo-alerts.core/take-prompt-task!#persists-across-renders' ||
          item.id === 'respo-alerts.core/PromptPluginNodeCursorState:PromptActions#stateful-dispatch-for-plugins' ||
          item.id === 'respo-alerts.core/PromptPluginNodeCursorState:PromptActions#stores-callback-across-render' ||
          item.id === 'respo-alerts.core/TypedAlertPluginState:AlertActions#typed-alert-dispatch' ||
          item.id === 'respo-alerts.core/TypedModalPluginState:ModalActions#preserves-return-and-extra-state') {
        ownerFeatures.push(':io');
      }
      ownerFeatures.forEach((feature) => features.add(feature));
      operations.push(['edit', 'def', target, '--input-format', 'json-ast', '--code',
        JSON.stringify(['defn', target.split('/')[1], [], attached.code, '&unit'])]);
      operations.push(['edit', 'schema', target, '--input-format', 'json-ast', '--code',
        JSON.stringify(['::', "'Fn", ['{}', [':args', ['[]']], [':return', "'Unit"],
          [':features', ['#{}', ...ownerFeatures]], [':open', ':decode']]])]);
      calls.push([target]);
    }
    const entry = 'respo-alerts.core/replay-attached!';
    operations.push(['edit', 'def', entry, '--input-format', 'json-ast', '--code',
      JSON.stringify(['defn', 'replay-attached!', [], ...calls, '&unit'])]);
    operations.push(['edit', 'schema', entry, '--input-format', 'json-ast', '--code',
      JSON.stringify(['::', "'Fn", ['{}', [':args', ['[]']], [':return', "'Unit"],
        [':features', ['#{}', ...features]]]])]);
    const args = ['edit', 'transaction', '--code', JSON.stringify(operations)];
    const preview = JSON.parse(invoke(snapshot, ...args, '--dry-run', '--format', 'json'));
    invoke(snapshot, ...args, '--expect-revision', preview.scoped_revision, '--format', 'edn');
    const roots = ['--entry', 'demo', '--init-fn', entry, '--reload-fn', entry];
    invoke(snapshot, ...roots);
    const output = join(directory, 'js');
    invoke(snapshot, ...roots, '--emit-path', output, 'js');
    // A separate process keeps the replay's core trait registrations out of the render graph.
    execFileSync(process.execPath, ['--input-type=module', '--eval',
      `const tests = await import(${JSON.stringify(pathToFileURL(join(output, 'respo-alerts.core.mjs')).href)}); tests.replay_attached_$x_();`],
      { timeout: 60000, stdio: 'inherit' });
    console.log(`Alerts: ${selected.tests.length} canonical tests replayed on native/generated JS`);

    // The old cursor/data callback must fail before a user clicks Confirm (#102).
    const legacyTarget = 'respo-alerts.core/legacy-confirm-dispatch';
    const legacyOperations = [['edit', 'def', legacyTarget, '--input-format', 'cirru', '--code',
      'quote $ defn legacy-confirm-dispatch ()\n  let\n      plugin $ use-confirm ({} (:cursor $ [])) ({})\n    .show plugin (fn (cursor data) &unit) (fn () &unit)']];
    const legacyArgs = ['edit', 'transaction', '--code', JSON.stringify(legacyOperations)];
    const legacyPreview = JSON.parse(invoke(snapshot, ...legacyArgs, '--dry-run', '--format', 'json'));
    invoke(snapshot, ...legacyArgs, '--expect-revision', legacyPreview.scoped_revision, '--format', 'edn');
    assert.throws(() => invoke(snapshot, '--check-only', '--init-fn', legacyTarget, '--reload-fn', legacyTarget),
      (error) => {
        assert.equal(error.status, 1);
        assert.match(`${error.stdout}${error.stderr}`, /E_FN_ARG_TYPE_MISMATCH/);
        return true;
      });
  } finally {
    try {
      assert.deepEqual(await readFile(canonical), before, 'replay must preserve canonical Snapshot bytes');
    } finally {
      await rm(directory, { recursive: true, force: true });
    }
  }
});

/** Extract the tag name from a Calcit Symbol tag (e.g. Symbol(:div) -> 'div'). */
const tagName = (tag) => typeof tag === 'symbol' ? tag.description?.replace(/^:/, '') : tag?.value;

/** Find the first named Element in the local nominal component tree without revisiting objects. */
function findElement(node, name, seen = new WeakSet()) {
  if (node === null || typeof node !== 'object' || seen.has(node)) return null;
  seen.add(node);
  if (node.__struct === 'respo.schema/Element' && tagName(node.name) === name) {
    return node;
  }
  if (Array.isArray(node)) {
    for (const child of node) {
      const found = findElement(child, name, seen);
      if (found !== null) return found;
    }
    return null;
  }
  for (const key of ['tree', 'fields', 'children', 'node']) {
    if (node[key] !== undefined && node[key] !== null) {
      const found = findElement(node[key], name, seen);
      if (found !== null) return found;
    }
  }
  return null;
}

/** Read a rendered Element's callback, failing if the expected handler is absent. */
function eventHandler(element, name = 'click') {
  assert.ok(element, 'event target must be rendered');
  const handler = element.event?.get?.(c.newTag(name));
  assert.ok(typeof handler === 'function', `target must have a ${name} handler`);
  return handler;
}

test('confirm delivers the checked event map and dispatch before closing', () => {
  const calls = [];
  const dispatch = () => {};
  const event = c.parse_cirru_edn('{} (:type :click) (:value |confirmed)');
  const component = comp_confirm_modal(c.parse_cirru_edn('{}'), true,
    (received, receivedDispatch) => calls.push(['confirm', received, receivedDispatch]),
    (receivedDispatch) => calls.push(['close', receivedDispatch]));
  const click = eventHandler(findElement(component, 'button'));
  click(event, dispatch);
  assert.deepEqual(calls, [['confirm', event, dispatch], ['close', dispatch]]);
  calls.length = 0;
  for (const missingType of [c.parse_cirru_edn('{}'), c.parse_cirru_edn('{} (:value |confirmed)')]) {
    assert.throws(() => click(missingType, dispatch), /Confirm event requires :type/);
    assert.deepEqual(calls, [], 'missing type must not invoke application callbacks');
  }
  for (const invalid of [null, 42, {}, c.parse_cirru_edn('{} (|type :click)')]) {
    assert.throws(() => click(invalid, dispatch));
    assert.deepEqual(calls, [], 'invalid events must not invoke application callbacks');
  }
});

test('trigger supports absent styles and active overrides without changing child rendering', () => {
  const child = comp_prompt_modal(states, c.parse_cirru_edn('{}'), false, () => {}, () => {});
  for (const active of [false, true]) {
    assert.doesNotMatch(make_string(comp_trigger(active, child, null)), /undefined/);
    assert.equal(make_string(comp_trigger(active, child, null)),
      make_string(comp_trigger(active, child, c.parse_cirru_edn('{}'))));
    const options = c.parse_cirru_edn('{} (:trigger-style $ {} (:color |blue)) (:trigger-active-style $ {} (:color |red))');
    assert.match(make_string(comp_trigger(active, child, options)), active ? /color:red/ : /color:blue/);
  }
  assert.throws(() => comp_trigger(true, child,
    c.parse_cirru_edn('{} (:trigger-active-style 42)')), /Style must be Map or nil/);
});

test('menu renders and selects Enum and Map items, including clear and style overrides', () => {
  const selected = [];
  const options = c.parse_cirru_edn('{} (:title |Choose) (:style $ {} (:padding 12)) (:items $ [] (:: :item |a |A) ({} (:value :b) (:display |B)))');
  const component = comp_modal_menu(options, true, () => {}, (item) => selected.push(item));
  const html = make_string(component);
  assert.match(html, /Choose/);
  assert.match(html, /padding:12px/);
  assert.match(html, />A</);
  assert.match(html, />B</);
  // The title's Clear button is the first span with a click handler.
  const findClick = (node, text) => {
    if (node === null || typeof node !== 'object') return null;
    if (node.__struct === 'respo.schema/Element') {
      const markup = make_string(node);
      if (markup.includes(text) && !markup.includes('<div', 1)) {
        if (node.event?.has?.(c.newTag('click'))) return node;
      }
    }
    if (Array.isArray(node)) {
      for (const child of node) {
        const found = findClick(child, text);
        if (found !== null) return found;
      }
      return null;
    }
    for (const key of ['tree', 'fields', 'children', 'node']) {
      if (node[key] !== undefined && node[key] !== null) {
        const found = findClick(node[key], text);
        if (found !== null) return found;
      }
    }
    return null;
  };
  eventHandler(findClick(component, '>A<'))({}, () => {});
  eventHandler(findClick(component, '>B<'))({}, () => {});
  eventHandler(findClick(component, '>Clear<'))({}, () => {});
  assert.deepEqual(selected.map((item) => item === null ? null : c.to_js_data(item)),
    [['item', 'a', 'A'], ['item', 'b', 'B'], null]);
  assert.throws(() => comp_modal_menu(c.parse_cirru_edn('{} (:items $ {})'), true,
    () => {}, () => assert.fail('invalid input must not call selection')), /Menu items must be List/);
});

test('prompt input and keyboard handlers preserve state and callbacks in both modes', () => {
  for (const multiline of [false, true]) {
    const options = c.parse_cirru_edn(`{} (:multiline? ${multiline})`);
    const text = '更新文本 🐈';
    const calls = [];
    const updates = [];
    const dispatch = (op) => { updates.push(op); };
    const finish = (value, d) => { calls.push(['finish', value, d]); };
    const close = (d) => { calls.push(['close', d]); };
    const render = (state) => comp_prompt_modal(state, options, true, finish, close);
    const name = multiline ? 'textarea' : 'input';
    let control = findElement(render(states), name);

    eventHandler(control, 'input')(c.parse_cirru_edn('{} (:type :input) (:value "|更新文本 🐈")'), dispatch);
    const changed = updates.at(-1);
    assert.equal(changed.tag, 'states');
    assert.deepEqual(c.to_js_data(changed.fields[0]), []);
    assert.equal(c.to_js_data(changed.fields[1]).text, text);
    assert.deepEqual(calls, []);

    control = findElement(render(new Map([...states, [c.newTag('data'), changed.fields[1]]])), name);
    let prevented = 0;
    const nativeEvent = { preventDefault() { prevented += 1; } };
    if (multiline) {
      eventHandler(control, 'keydown')(respoEvent('{} (:key-code 13)', nativeEvent), dispatch);
      assert.deepEqual(calls, []);
      assert.equal(prevented, 0, 'plain Enter must retain textarea newline behavior');
    }
    eventHandler(control, 'keydown')(respoEvent(`{} (:key-code 13) (:meta? ${multiline})`, nativeEvent), dispatch);
    assert.equal(prevented, 1, 'consume submit Enter before a callback can focus a new button');
    assert.deepEqual(calls, [['finish', text, dispatch], ['close', dispatch]]);
    assert.equal(updates.at(-1).fields[1].size, 0);

    calls.length = 0;
    updates.length = 0;
    eventHandler(control, 'keydown')(c.parse_cirru_edn('{} (:key-code 27)'), dispatch);
    assert.deepEqual(calls, [['close', dispatch]]);
    assert.equal(updates.at(-1).fields[1].size, 0);
  }
});

test('prompt reopens with its current initial value after submitting', () => {
  const options = c.parse_cirru_edn('{} (:initial |saved-text)');
  const submitted = [];
  const updates = [];
  const component = comp_prompt_modal(states, options, true,
    (value) => submitted.push(value), () => {});
  assert.match(make_string(component), /value="saved-text"/);

  const button = findElement(component, 'button');
  assert.ok(button, 'prompt submit button must be rendered');
  const click = eventHandler(button, 'click');
  click({}, (op) => {
    assert.equal(op.tag, 'states', 'component state goes out as a :states op');
    updates.push(op.fields[1]);
  });

  assert.deepEqual(submitted, ['saved-text']);
  assert.equal(updates.at(-1)?.size, 0, 'closing must discard stale input state');
  const updatedOptions = c.parse_cirru_edn('{} (:initial |updated-text)');
  const reopened = comp_prompt_modal(c.parse_cirru_edn('{} (:cursor $ []) (:data $ {})'),
    updatedOptions, true, () => {}, () => {});
  assert.match(make_string(reopened), /value="updated-text"/);
});

for (const multiline of [false, true]) {
  for (const [name, setting, expected] of [
    ['absent', '', undefined],
    ['empty', '(:placeholder |)', ''],
    ['provided', '(:placeholder |Example)', 'Example'],
    ['unicode', '(:placeholder |请输入😀)', '请输入😀'],
  ]) {
    test(`${multiline ? 'textarea' : 'input'} renders with ${name} placeholder`, () => {
      const options = c.parse_cirru_edn(`{} (:multiline? ${multiline}) ${setting}`);
      const unexpectedCallback = () => assert.fail('render must not invoke event callbacks');
      const component = comp_prompt_modal(states, options, true,
        unexpectedCallback, unexpectedCallback);
      const html = make_string(component);
      const control = html.match(multiline ? /<textarea\b[^>]*>/ : /<input\b[^>]*>/)?.[0];
      assert.ok(control, 'prompt control must be rendered');
      if (expected === undefined) assert.doesNotMatch(control, /placeholder=/);
      else assert.ok(control.includes(`placeholder="${expected}"`));
      assert.doesNotMatch(control, /undefined/);
    });
  }

  for (const [name, setting] of [
    ['number', '(:placeholder 42)'], ['boolean', '(:placeholder true)'],
    ['tag', '(:placeholder :Example)'], ['map', '(:placeholder $ {})'],
    ['list', '(:placeholder $ [])'],
  ]) {
    test(`${multiline ? 'textarea' : 'input'} rejects ${name} placeholder`, () => {
      const options = c.parse_cirru_edn(`{} (:multiline? ${multiline}) ${setting}`);
      const unexpectedCallback = () => assert.fail('invalid options must not invoke callbacks');
      assert.throws(() => comp_prompt_modal(states, options, true,
        unexpectedCallback, unexpectedCallback), /String/);
    });
  }
}

/** Read one field from a nominal Calcit struct. */
const recordField = (record, name) => record[name];
/** Unwrap a component's rendered root Element; optional subtrees must not leave an empty root. */
const rootElement = (component) => recordField(component, 'tree').fields[0].fields[0];
/** List the keyed child pairs of an Element, in render order. */
const childPairs = (element) => [...recordField(element, 'children')];
const childKeys = (element) => childPairs(element).map((pair) => recordField(pair, 'key'));
const childElement = (element, index) => recordField(childPairs(element)[index], 'node').fields[0].fields[0];

test('optional modal subtrees render as keyed children without implicit nil (#2121)', () => {
  const noop = () => {};
  const options = (source) => c.parse_cirru_edn(source);
  const cases = [
    ['comp-modal', (show, opts) => comp_modal(opts, show, noop), '{} (:title |T)', true],
    ['comp-drawer', (show, opts) => comp_drawer(opts, show, noop), '{} (:title |T)', true],
    ['comp-modal-menu', (show, opts) => comp_modal_menu(opts, show, noop, noop), '{} (:title |T) (:items $ [])', false],
    ['comp-alert-modal', (show, opts) => comp_alert_modal(opts, show, noop, noop), '{}', true],
    ['comp-confirm-modal', (show, opts) => comp_confirm_modal(opts, show, noop, noop), '{}', true],
    ['comp-prompt-modal', (show, opts) => comp_prompt_modal(states, opts, show, noop, noop), '{}', true],
  ];
  for (const [name, render, source, positioned] of cases) {
    const hidden = render(false, options(source));
    const style = positioned ? ' style="position:absolute;"' : '';
    assert.equal(make_string(hidden), `<div data-comp="${name}"${style}></div>`, `${name} hidden`);
    assert.deepEqual(childKeys(rootElement(hidden)), [], `${name} hidden has no children`);
    const shown = render(true, options(source));
    assert.deepEqual(childKeys(rootElement(shown)), [0], `${name} keeps backdrop key 0`);
    // The backdrop keeps the card at 0 and the Esc listener at 1.
    assert.deepEqual(childKeys(childElement(rootElement(shown), 0)), [0, 1], `${name} backdrop keys`);
    assert.match(make_string(shown), /data-comp="comp-esc-listener"/);
  }
});

test('modal, drawer and menu titles are optional keyed card children', () => {
  const noop = () => {};
  const card = (component) => childElement(childElement(rootElement(component), 0), 0);
  for (const [render, items] of [
    [(opts) => comp_modal(opts, true, noop), ''],
    [(opts) => comp_drawer(opts, true, noop), ''],
    [(opts) => comp_modal_menu(opts, true, noop, noop), ' (:items $ [])'],
  ]) {
    const titled = render(c.parse_cirru_edn(`{} (:title |T)${items}`));
    const untitled = render(c.parse_cirru_edn(`{}${items}`));
    assert.deepEqual(childKeys(card(titled)), [0, 1]);
    assert.deepEqual(childKeys(card(untitled)), [1]);
    assert.match(make_string(titled), /<span>T<\/span>/);
    assert.doesNotMatch(make_string(untitled), /style-modal-title|>Clear</);
  }
  // Without a render callback the body falls back to a text node instead of a bare string child.
  assert.match(make_string(comp_modal(c.parse_cirru_edn('{}'), true, noop)), /<span>TODO render body<\/span>/);
  assert.match(make_string(comp_drawer(c.parse_cirru_edn('{}'), true, noop)), /<span>TODO render body<\/span>/);
});

test('trigger active class is explicit in both branches', () => {
  const child = comp_prompt_modal(states, c.parse_cirru_edn('{}'), false, () => {}, () => {});
  const idle = make_string(comp_trigger(false, child, null));
  const active = make_string(comp_trigger(true, child, null));
  assert.match(idle, /<div class="style-trigger__respo-alerts_trigger"><\/div><\/div>$/);
  assert.doesNotMatch(idle, /style-trigger-active/);
  assert.match(active, /<div class="style-trigger__respo-alerts_trigger style-trigger-active__respo-alerts_trigger"><\/div><\/div>$/);
});


test('typed modal forwards close dispatch and preserves extra state', () => {
  const initial = c.parse_cirru_edn('{} (:cursor $ [] :quick |mixed 2) (:data $ {} (:show? true) (:legacy |keep))');
  let onClose;
  const opts = c._$n__$M_(c.newTag('render'), (close) => { onClose = close; return comp_modal(c._$n__$M_(), false, () => {}); });
  const ops = [];
  const plugin = use_modal_with(initial, opts, (cursor, payload) => ({ cursor, payload }));
  assert.match(make_string(plugin.fields[0]), /style-modal-card/);
  assert.equal(typeof onClose, 'function');
  onClose((op) => { ops.push(op); });
  assert.equal(ops.length, 1);
  assert.ok(c._$e_(ops[0].cursor, c.parse_cirru_edn('[] :quick |mixed 2')));
  assert.equal(ops[0].payload.get(c.newTag('show?')), false);
  assert.equal(ops[0].payload.get(c.newTag('legacy')), 'keep');
});

test('typed drawer uses caller operations for show and close', () => {
  const initial = c.parse_cirru_edn('{} (:cursor $ [] :drawer |mixed 2) (:data $ {} (:show? true) (:legacy |keep))');
  let onClose;
  const opts = c._$n__$M_(c.newTag('render'), (close) => { onClose = close; return comp_modal(c._$n__$M_(), false, () => {}); });
  const updates = [];
  const plugin = use_drawer_with(initial, opts, (cursor, payload) => ({ cursor, payload }));
  const implSym = Object.getOwnPropertySymbols(TypedDrawerState$colonDrawerActions).find((sym) => typeof TypedDrawerState$colonDrawerActions[sym] === 'object');
  const method = (name) => TypedDrawerState$colonDrawerActions[implSym][name];
  const dispatch = (op) => { updates.push(op); };
  method('show')(plugin, dispatch);
  method('close')(plugin, dispatch);
  onClose(dispatch);
  assert.equal(updates.length, 3);
  assert.deepEqual(updates.map(({payload}) => payload.get(c.newTag('show?'))), [true, false, false]);
  for (const op of updates) {
    assert.ok(c._$e_(op.cursor, c.parse_cirru_edn('[] :drawer |mixed 2')));
    assert.equal(op.payload.get(c.newTag('legacy')), 'keep');
  }
});


test('typed prompt preserves input, validation and submit dispatch', () => {
  const calls = [];
  const updates = [];
  const initial = c.parse_cirru_edn('{} (:cursor $ [] :modal |field 2) (:data $ {} (:text |old) (:legacy |keep))');
  const options = c._$n__$M_(c.newTag('validator'), (value) => value === 'ok' ? '' : 'invalid');
  const dispatch = (op) => updates.push(op);
  const write = (cursor, payload, d) => d({ cursor, payload });
  const render = (state) => comp_prompt_modal_with(state, options, true,
    (value, d) => calls.push(['finish', value, d]), (d) => calls.push(['close', d]), write);
  let control = findElement(render(initial), 'input');
  eventHandler(control, 'input')(c.parse_cirru_edn('{} (:type :input) (:value |ok)'), dispatch);
  assert.equal(updates.at(-1).payload.get(c.newTag('text')), 'ok');
  assert.equal(updates.at(-1).payload.get(c.newTag('legacy')), 'keep');
  assert.ok(c._$e_(updates.at(-1).cursor, c.parse_cirru_edn('[] :modal |field 2')));
  const invalid = render(initial);
  eventHandler(findElement(invalid, 'button'))({}, dispatch);
  assert.equal(updates.at(-1).payload.get(c.newTag('failure')), 'invalid');
  assert.deepEqual(calls, []);
  const updated = new Map([...initial, [c.newTag('data'), c.parse_cirru_edn('{} (:text |ok) (:legacy |keep)')]]);
  eventHandler(findElement(render(updated), 'button'))({}, dispatch);
  assert.deepEqual(calls, [['finish', 'ok', dispatch], ['close', dispatch]]);
  assert.equal(updates.at(-1).payload.size, 0);
});


test('library default entry loads without dev-only Reel dependency (#157)', async () => {
  await mkdir('.calcit', { recursive: true });
  const consumer = await mkdtemp(resolve('.calcit/alerts-no-reel-'));
  const modulesDir = join(consumer, '.calcit', 'modules');
  try {
    await mkdir(modulesDir, { recursive: true });
    for (const mod of ['respo.calcit', 'respo-ui.calcit', 'respo-router.calcit', 'js-ffi']) {
      await symlink(resolve('.calcit/modules', mod), join(modulesDir, mod), 'dir');
    }
    await symlink(resolve('.'), join(modulesDir, 'alerts.calcit'), 'dir');
    const calcitBin = process.env.CALCIT_BIN ?? 'calcit';
    execFileSync(calcitBin, ['eval', '--dep', join(modulesDir, 'alerts.calcit') + '/', 'respo-alerts.core/library-smoke!'],
      { cwd: consumer, encoding: 'utf8', timeout: 60000, stdio: ['ignore', 'pipe', 'pipe'] });
    execFileSync(calcitBin, [resolve('calcit.cirru'), '--check-only'],
      { cwd: consumer, encoding: 'utf8', timeout: 60000, stdio: ['ignore', 'pipe', 'pipe'] });
  } finally {
    await rm(consumer, { recursive: true, force: true });
  }
});

test('typed alert uses the caller operation for both close and default read', () => {
  const states = c.parse_cirru_edn('{} (:cursor $ [] :alert |mixed 2) (:data $ {} (:show? true) (:text |hello) (:legacy |keep))');
  const updates = [];
  const plugin = use_alert_with(states, c._$n__$M_(), (cursor, payload) => ({ cursor, payload }));
  eventHandler(findElement(plugin.fields[0], 'button'))(c._$n__$M_(), (op) => updates.push(op));
  assert.equal(updates.length, 2);
  for (const op of updates) {
    assert.ok(c._$e_(op.cursor, c.parse_cirru_edn('[] :alert |mixed 2')));
    assert.equal(op.payload.get(c.newTag('show?')), false);
    assert.equal(op.payload.get(c.newTag('legacy')), 'keep');
  }
});

test('typed modal menu handles selection, Clear (nil), close dispatch, invalid :on-result, and error propagation (#94)', () => {
  const findClick = (node, text) => {
    if (node === null || typeof node !== 'object') return null;
    if (node.__struct === 'respo.schema/Element') {
      const markup = make_string(node);
      if (markup.includes(text) && !markup.includes('<div', 1)) {
        if (node.event?.has?.(c.newTag('click'))) return node;
      }
    }
    if (Array.isArray(node)) {
      for (const child of node) {
        const found = findClick(child, text);
        if (found !== null) return found;
      }
      return null;
    }
    for (const key of ['tree', 'fields', 'children', 'node']) {
      if (node[key] !== undefined && node[key] !== null) {
        const found = findClick(node[key], text);
        if (found !== null) return found;
      }
    }
    return null;
  };
  const initial = c.parse_cirru_edn('{} (:cursor $ [] :menu |branch 1) (:data $ {} (:show? true) (:legacy |keep))');
  const results = [];
  const updates = [];
  const dispatch = (op) => updates.push(op);
  const items = c.parse_cirru_edn('[] (:: :item |main |Main) ({} (:value :dev) (:display |Dev))');
  const opts = c._$n__$M_(
    c.newTag('title'), 'Branch',
    c.newTag('items'), items,
    c.newTag('on-result'), (result, d) => { results.push([result === null ? null : c.to_js_data(result), d === dispatch]); },
  );
  const plugin = use_modal_menu_with(initial, opts, (cursor, payload) => ({ cursor, payload }));
  const tree = plugin.fields[0];
  eventHandler(findClick(tree, '>Main<'))({}, dispatch);
  eventHandler(findClick(tree, '>Dev<'))({}, dispatch);
  eventHandler(findClick(tree, '>Clear<'))({}, dispatch);
  assert.deepEqual(results, [[['item', 'main', 'Main'], true], [['item', 'dev', 'Dev'], true], [null, true]]);
  assert.equal(updates.length, 3);
  for (const op of updates) {
    assert.ok(c._$e_(op.cursor, c.parse_cirru_edn('[] :menu |branch 1')));
    assert.equal(op.payload.get(c.newTag('show?')), false);
    assert.equal(op.payload.get(c.newTag('legacy')), 'keep');
  }
  const missingResultOpts = c._$n__$M_(c.newTag('title'), 'Branch', c.newTag('items'), items);
  const missingPlugin = use_modal_menu_with(initial, missingResultOpts, (cursor, payload) => ({ cursor, payload }));
  assert.throws(() => eventHandler(findClick(missingPlugin.fields[0], '>Clear<'))({}, dispatch), /:on-result to be a function/);
  const throwingComponent = comp_modal_menu(missingResultOpts, true, () => {}, () => { throw new Error('boom-select'); });
  assert.throws(() => eventHandler(findClick(throwingComponent, '>Main<'))({}, dispatch), /boom-select/);
});
