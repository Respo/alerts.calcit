
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |respo-alerts
  :entries $ {}
    :default $ {} (:description "|Library entry without dev-only Reel dependency") (:init-fn 'respo-alerts.core/library-smoke!) (:reload-fn 'respo-alerts.core/library-smoke!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'respo-alerts.schema/Op
    :demo $ {} (:description "|Demo application with Reel devtools") (:init-fn 'respo-alerts.main/main!) (:reload-fn 'respo-alerts.main/reload!) (:target :browser)
      :modules $ [] |reel.calcit/
      :type-slots $ {} $ :dispatch-op 'respo-alerts.schema/Op
  :files $ {}
    'respo-alerts.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                states $ bind-reel-states reel $ fn (cursor next-state)
                  fn-type $ Fn (List respo.schema/CoordKey) respo-alerts.schema/StateValue $ -> respo-alerts.schema/Op
                  respo-alerts.schema/Op :states cursor next-state
              div
                {}
                  :class-name $ join-classes ([] css/global css/fullscreen css/column) ([])
                  :style $ {} $ :padding 20
                div ({})
                  a
                    {} (:href |https://respo-mvc.org/) (:target |_blank)
                    img $ {} (:class-name style-logo)
                      :src |https://cos-sh.tiye.me/cos-up/bb4c2755050318e864b56f59145d726e-SubstractRespo.png
                space-y 40
                comp-hooks-usages $ >> states :hooks
                space-y 40
                comp-controlled-modals $ >> states :controlled
                space-y 40
                comp-demo-trigger $ >> states :trigger
                if dev?
                  Some $ comp-inspect |states states $ {} (:bottom 0)
                  , None
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :schema $ quote $ Fn
            reel.typed/State respo-alerts.schema/Op $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
            Fn reel.typed/Control (-> Unit) (:features :io :js-ffi :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
            :open :decode
        'comp-controlled-modals $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-controlled-modals (states)
            let
                demo-modal $ use-modal (>> states :modal)
                  -> (modal-options) (.with-title |demo)
                    .with-style $ {} $ :width 400
                    .with-render $ fn (on-close)
                      fn-type $ Fn respo-alerts.schema/CloseFn $ -> respo.schema/NodeValue
                      div ({}) (<> "|Place for child content")
                        button $ {} (:class-name css/button) (:inner-text |Close)
                          :on-click $ dispatch-fn (_e d!) (on-close d!)
                demo-modal-menu $ use-modal-menu (>> states :modal-menu)
                  -> (modal-menu-options) (.with-title |Demo)
                    .with-style $ {} $ :width 300
                    .with-items $ [] (respo-alerts.schema/MenuItem :item |a |A)
                      respo-alerts.schema/MenuItem :item |b $ div ({}) (<> |B)
                    .with-on-result $ fn (result _d!)
                      fn-type $ Fn (JsNullish respo-alerts.schema/MenuItem) respo-alerts.schema/Dispatcher (-> Unit) (:features :io)
                      println "|got result" result
                demo-drawer $ use-drawer (>> states :drawer)
                  -> (drawer-options) (.with-title |demo)
                    .with-render $ fn (on-close)
                      fn-type $ Fn respo-alerts.schema/CloseFn $ -> respo.schema/NodeValue
                      div ({}) (<> "|Place for child content")
                        button $ {} (:class-name css/button) (:inner-text |Close)
                          :on-click $ dispatch-fn (_e d!) (on-close d!)
              div ({})
                div ({}) (<> "|Modal usage")
                div
                  {} $ :style $ {} (:padding "|8px 0px")
                  button $ {} (:inner-text "|show modal") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!) (.open! demo-modal d!)
                  space-x 8
                  button $ {} (:inner-text "|show modal menu") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!) (.show demo-modal-menu d!)
                  space-x 8
                  button $ {} (:inner-text "|show drawer") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!) (.open! demo-drawer d!)
                  .ui demo-modal
                  .ui demo-modal-menu
                  .ui demo-drawer
          :schema $ quote $ Fn respo.schema/States (-> respo.schema/Component) (:features :io :js-ffi :state) (:open :decode)
        'comp-demo-trigger $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-demo-trigger (states)
            let
                cursor $ decode-map-as
                  read-field-or states :cursor $ []
                  List respo.schema/CoordKey
                state $ as-state-map $ read-field-or states :data
                  {} $ :visible? false
              div ({})
                div ({}) (<> |Trigger)
                div ({})
                  comp-trigger (read-bool state :visible? false)
                    button $ {} (:inner-text |Toggle) (:class-name css/button)
                      :on-click $ dispatch-fn (_e d!)
                        hooks/dispatch-state! states cursor
                          &map:assoc state :visible? $ not $ read-bool state :visible? false
                          , d!
                    {}
          :schema $ quote $ Fn respo.schema/States (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'comp-hooks-usages $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-hooks-usages (states)
            let
                alert-plugin $ use-alert (>> states :alert)
                  -> (alert-options) (.with-title |demo)
                alert-text-plugin $ use-alert (>> states :alert-text)
                  -> (alert-options) (.with-title |demo)
                confirm-plugin $ use-confirm (>> states :confirm)
                  -> (confirm-options) (.with-title |demo)
                confirm-prompt-plugin $ use-prompt (>> states :confirm-prompt)
                  -> (prompt-options) (.with-text "|Input confirm text") (.with-placeholder "|Confirm text")
                    .with-validator $ fn (text)
                      fn-type $ Fn String $ -> String
                      if (blank? text) "|Please enter text" |
                prompt-plugin $ use-prompt (>> states :prompt)
                  -> (prompt-options) (.with-title |demo)
                prompt-multilines-plugin $ use-prompt (>> states :multilines-prompt)
                  -> (prompt-options) (.with-title "|demo multilines")
                    .with-text "|This would be a very long content of alerts, like some prompt... write multiple lines:"
                    .with-initial $ str $ rand_int 100
                    .with-input-class css/font-code!
                    .with-multiline true
                prompt-validation-plugin $ use-prompt (>> states :validation-prompt)
                  -> (prompt-options) (.with-title |validated)
                    .with-text "|This would be a very long content of alerts, like some prompt... write multiple lines:"
                    .with-initial $ str $ rand_int 100
                    .with-input-class css/font-code!
                    .with-multiline true
                    .with-validator validate-cirru-source
              div ({})
                div ({}) (<> |Hooks)
                div ({})
                  comp-trigger (.show? alert-plugin)
                    button $ {} (:inner-text "|show alert") (:class-name css/button)
                      :on-click $ dispatch-fn (_e d!) (.show alert-plugin d! None)
                    {}
                  space-x 8
                  button $ {} (:inner-text "|show alert text") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!)
                      .ask! alert-text-plugin d! "|DEMO text" $ fn (_inner-d!)
                        fn-type $ Fn respo-alerts.schema/Dispatcher (-> Unit) (:features :io)
                        println "|alert acknowledged"
                  space-x 8
                  button $ {} (:inner-text "|show confirm") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!)
                      .show confirm-plugin d! $ fn () $ println "|after confirmed"
                  space-x 8
                  button $ {} (:inner-text "|show confirm with text") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!)
                      .ask! confirm-prompt-plugin d! |confirm-me $ fn (text inner-d!)
                        fn-type $ Fn String respo-alerts.schema/Dispatcher (-> Unit) (:features :io :state)
                        .ask! confirm-plugin inner-d! (str "|Confirmed: " text)
                          fn (confirmed? _d2!)
                            fn-type $ Fn Bool respo-alerts.schema/Dispatcher (-> Unit) (:features :io)
                            println "|confirm result:" confirmed?
                  space-x 8
                  button $ {} (:inner-text "|show prompt") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!)
                      .ask! prompt-plugin d! |initial-row-text $ fn (text _inner-d!)
                        fn-type $ Fn String respo-alerts.schema/Dispatcher (-> Unit) (:features :io)
                        println "|read from prompt" $ to-lispy-string text
                  space-x 8
                  button $ {} (:inner-text "|show multilines prompt") (:class-name css/button)
                    :on-click $ dispatch-fn (_e d!)
                      .show prompt-multilines-plugin d! $ fn (text)
                        fn-type $ Fn String (-> Unit) (:features :io :state)
                        println "|read from prompt" $ to-lispy-string text
                  space-x 8
                  comp-trigger (.show? prompt-validation-plugin)
                    button $ {} (:inner-text "|show validated prompt") (:class-name css/button)
                      :on-click $ dispatch-fn (_e d!)
                        .show prompt-validation-plugin d! $ fn (text)
                          fn-type $ Fn String (-> Unit) (:features :io :state)
                          println "|read from prompt" $ to-lispy-string text
                    {}
                .ui alert-plugin
                .ui confirm-plugin
                .ui confirm-prompt-plugin
                .ui prompt-plugin
                .ui prompt-multilines-plugin
                .ui prompt-validation-plugin
                .ui alert-text-plugin
          :schema $ quote $ Fn respo.schema/States (-> respo.schema/Component) (:features :io :js-ffi :state) (:open :decode)
        'style-logo $ %{} 'CodeEntry
          :code $ quote $ defstyle style-logo
            {} $ |& $ {} (:width 120)
          :schema $ quote String
        'validate-cirru-source $ %{} 'CodeEntry
          :code $ quote $ defn validate-cirru-source (source)
            match (try-parse-cirru-list source)
              (:ok forms)
                if (empty? forms) "|Expected at least one Cirru form" |
              (:err error) error
          :schema $ quote $ Fn String (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |rejects-empty-and-invalid-parse-results)
            :code $ quote $ do
              assert= | $ validate-cirru-source |a
              assert= false $ blank? $ validate-cirru-source (char-from-code 40)
              assert= false $ blank? $ validate-cirru-source (char-from-code 34)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.comp.container $ :require (respo-ui.core :as ui)
          respo.css :refer $ defstyle
          respo-ui.css :as css
          respo.core :refer $ defcomp >> <> div button textarea span img a dispatch-fn
          respo.comp.space :refer $ space-x space-y
          reel.comp.reel :refer $ comp-typed-reel
          respo-alerts.config :refer $ dev?
          respo-alerts.core :refer $ comp-modal comp-modal-menu use-alert use-confirm use-prompt use-modal use-modal-menu use-drawer as-state-map alert-options confirm-options prompt-options modal-options drawer-options modal-menu-options
          respo.comp.inspect :refer $ comp-inspect
          respo-alerts.style :as style
          |@calcit/std :refer $ rand_int
          respo-alerts.trigger :refer $ comp-trigger
          respo-alerts.util :refer $ read-field read-field-or read-bool join-classes
          reel.typed :refer $ bind-reel-states
          respo.hooks :as hooks
    'respo-alerts.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/calcit-workflow/) (:title |Alerts) (:icon |http://cdn.tiye.me/logo/respo.png) (:storage-key |respo-alerts)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.config
    'respo-alerts.core $ %{} 'FileEntry
      :defs $ {}
        '*dialog-tasks $ %{} 'CodeEntry
          :code $ quote $ defref *dialog-tasks ({})
          :schema $ quote $ Ref
            Map (List respo.schema/CoordKey) DialogTask
        '*prompt-tasks $ %{} 'CodeEntry
          :code $ quote $ defref *prompt-tasks ({})
          :schema $ quote $ Ref
            Map (List respo.schema/CoordKey)
              Fn String (-> Unit) (:features :io :state)
        'AlertActions $ %{} 'CodeEntry
          :code $ quote $ deftrait AlertActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Option String
              -> Unit
              :features :io :state
            .ask! $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              , String
                Fn
                  Fn *dispatch-op (-> Unit) (:features :io :state)
                  -> R
                  :features :io :state
                -> Unit
                :generics R
                :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :schema $ quote Trait
        'AlertOptions $ %{} 'CodeEntry $ :code
          quote $ deftype AlertOptions schema/AlertOptions
        'AlertPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum AlertPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :bound respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo.schema/States
            :impls AlertActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'AlertPluginState:AlertActions $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertPluginState AlertActions
            .render $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
            .show $ fn (self d! text)
              match self
                (:plugin _node cursor state)
                  do (clear-dialog-task! cursor)
                    match text
                      (:some t)
                        hooks/dispatch-state! ({}) cursor
                          -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text t)
                          , d!
                      (:none)
                        hooks/dispatch-state! ({}) cursor
                          &map:assoc (as-state-map state) :show? true
                          , d!
                (:bound _node cursor state bound-states)
                  do (clear-dialog-task! cursor)
                    match text
                      (:some t)
                        hooks/dispatch-state! bound-states cursor
                          -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text t)
                          , d!
                      (:none)
                        hooks/dispatch-state! bound-states cursor
                          &map:assoc (as-state-map state) :show? true
                          , d!
            .ask! $ fn (self d! message callback)
              fn-type $ Fn AlertPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> R
                    :features :io :state
                  -> Unit
                  :generics R
                  :features :io :state
              match self
                (:plugin _node cursor state)
                  do
                    store-dialog-task! cursor $ DialogTask :alert $ fn (inner-d!)
                      fn-type $ Fn
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      callback inner-d!
                      , &unit
                    hooks/dispatch-state! ({}) cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text message)
                      , d!
                (:bound _node cursor state bound-states)
                  do
                    store-dialog-task! cursor $ DialogTask :alert $ fn (inner-d!)
                      fn-type $ Fn
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      callback inner-d!
                      , &unit
                    hooks/dispatch-state! bound-states cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text message)
                      , d!
            .close $ fn (self d!)
              match self
                (:plugin _node cursor state)
                  do (clear-dialog-task! cursor)
                    hooks/dispatch-state! ({}) cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
                (:bound _node cursor state bound-states)
                  do (clear-dialog-task! cursor)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
            .show? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |show-takes-optional-text)
            :code $ quote $ let
                cursor $ [] :alert-contract
                plugin $ alert-actions-plugin :plugin
                  respo.schema/Component :name :alert-contract :effects ([]) :listeners ([]) :tree None
                  , cursor $ {}
                calls $ ref $ assert-type ([]) (List *dispatch-op)
                dispatch! $ fn (op)
                  fn-type $ Fn *dispatch-op $ -> Unit
                  reset! calls $ .append @calls op
                  , &unit
              .show plugin dispatch! $ Some |hello
              .show plugin dispatch! None
              assert= 2 $ .len @calls
              match
                .unwrap $ first @calls
                (:states received-cursor received-state)
                  do (assert= cursor received-cursor)
                    assert= (Some |hello) (read-field received-state :text)
                _ $ assert= true false
              match
                .unwrap $ last @calls
                (:states received-cursor received-state)
                  do
                    assert= (Some true) (read-field received-state :show?)
                    assert= None $ read-field received-state :text
                _ $ assert= true false
            :tags $ #{} :regression :unit
        'AlertPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
          :schema $ quote Impl
        'CloseFn $ %{} 'CodeEntry $ :code
          quote $ deftype CloseFn schema/CloseFn
        'ConfirmActions $ %{} 'CodeEntry
          :doc "|Confirm plugin: .show(plugin, dispatch!, next-task) and .show-with-text(plugin, dispatch!, text, next-task). dispatch! receives one Enum operation, including (:: :states cursor data), and returns Unit; next-task receives no arguments and returns Unit. Do not pass the retired (cursor,data) state callback. .close clears the pending task before dispatching closed state."
          :code $ quote $ deftrait ConfirmActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Fn (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show-with-text $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              , String
                Fn (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
            .ask! $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              , String
                Fn Bool
                  Fn *dispatch-op (-> Unit) (:features :io :state)
                  -> R
                  :features :io :state
                -> Unit
                :generics R
                :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :schema $ quote Trait
        'ConfirmOptions $ %{} 'CodeEntry $ :code
          quote $ deftype ConfirmOptions schema/ConfirmOptions
        'ConfirmPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum ConfirmPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :bound respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo.schema/States
            :impls ConfirmActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'ConfirmPluginState:ConfirmActions $ %{} 'CodeEntry
          :code $ quote $ defimpl ConfirmPluginState ConfirmActions
            .render $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
            .show $ fn (self d! next-task)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  do
                    store-prompt-task! cursor $ as-prompt-task $ fn (_ignored)
                      fn-type $ Fn String (-> Unit) (:features :io :state)
                      next-task
                    hooks/dispatch-state! ({}) cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text |)
                      , d!
                (:bound _node cursor state bound-states)
                  do
                    store-prompt-task! cursor $ as-prompt-task $ fn (_ignored)
                      fn-type $ Fn String (-> Unit) (:features :io :state)
                      next-task
                    hooks/dispatch-state! bound-states cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text |)
                      , d!
            .show-with-text $ fn (self d! text next-task)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn (-> Unit) (:features :io :state)
                  -> Unit
                  :features :io :state
              match self
                (:plugin _node cursor state)
                  do
                    store-prompt-task! cursor $ as-prompt-task $ fn (_ignored)
                      fn-type $ Fn String (-> Unit) (:features :io :state)
                      next-task
                    hooks/dispatch-state! ({}) cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
                      , d!
                (:bound _node cursor state bound-states)
                  do
                    store-prompt-task! cursor $ as-prompt-task $ fn (_ignored)
                      fn-type $ Fn String (-> Unit) (:features :io :state)
                      next-task
                    hooks/dispatch-state! bound-states cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
                      , d!
            .ask! $ fn (self d! text callback)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn Bool
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> R
                    :features :io :state
                  -> Unit
                  :generics R
                  :features :io :state
              match self
                (:plugin _node cursor state)
                  do
                    store-dialog-task! cursor $ DialogTask :confirm $ fn (confirmed? inner-d!)
                      fn-type $ Fn Bool
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      callback confirmed? inner-d!
                      , &unit
                    hooks/dispatch-state! ({}) cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
                      , d!
                (:bound _node cursor state bound-states)
                  do
                    store-dialog-task! cursor $ DialogTask :confirm $ fn (confirmed? inner-d!)
                      fn-type $ Fn Bool
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      callback confirmed? inner-d!
                      , &unit
                    hooks/dispatch-state! bound-states cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
                      , d!
            .close $ fn (self d!)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  do (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                    hooks/dispatch-state! ({}) cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
                (:bound _node cursor state bound-states)
                  do (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
            .show? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |single-dispatch-zero-argument-task-and-close)
            :code $ quote $ let
                cursor $ [] :confirm-contract
                node $ respo.schema/Component :name :test :effects ([]) :listeners ([]) :tree None
                plugin $ confirm-actions-plugin :plugin node cursor $ {}
              .show plugin
                fn (op)
                  fn-type $ Fn *dispatch-op $ -> Unit
                  assert=
                    respo-alerts.schema/Op :states cursor $ {} (:show? true) (:text |)
                    , op
                  , &unit
                fn () &unit
              match (take-prompt-task! cursor)
                (:some task) (task |)
                (:none) (raise |Missing-confirm-task)
              assert= None $ take-prompt-task! cursor
              .show-with-text plugin
                fn (op)
                  fn-type $ Fn *dispatch-op $ -> Unit
                  assert=
                    respo-alerts.schema/Op :states cursor $ {} (:show? true) (:text |override)
                    , op
                  , &unit
                , |override $ fn () &unit
              .close plugin $ fn (op)
                fn-type $ Fn *dispatch-op $ -> Unit
                assert=
                  respo-alerts.schema/Op :states cursor $ {} $ :show? false
                  , op
                , &unit
              assert= None $ take-prompt-task! cursor
            :tags $ #{} :regression :unit
        'ConfirmPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl ConfirmPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
          :schema $ quote Impl
        'DialogTask $ %{} 'CodeEntry
          :code $ quote $ defenum DialogTask
            :alert $ Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            :confirm $ Fn Bool
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            :prompt $ Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
          :schema $ quote EnumDef
        'Dispatcher $ %{} 'CodeEntry $ :code
          quote $ deftype Dispatcher schema/Dispatcher
        'DrawerActions $ %{} 'CodeEntry
          :code $ quote $ deftrait DrawerActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :schema $ quote Trait
        'DrawerOptions $ %{} 'CodeEntry $ :code
          quote $ deftype DrawerOptions schema/DrawerOptions
        'DrawerPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum DrawerPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :bound respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo.schema/States
            :impls DrawerActions hooks/RespoPlugin hooks/OverlayOps
          :schema $ quote EnumDef
        'DrawerPluginState:DrawerActions $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerPluginState DrawerActions
            .render $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
            .show $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state true) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state true) d!
            .close $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state false) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state false) d!
            .show? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
          :schema $ quote Impl
        'DrawerPluginState:OverlayOps $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerPluginState hooks/OverlayOps
            .open? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
            .open! $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state true) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state true) d!
            .close! $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state false) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state false) d!
            .toggle! $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor
                    modal-updated-state state $ not $ modal-visible? state
                    , d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor
                    modal-updated-state state $ not $ modal-visible? state
                    , d!
          :schema $ quote Impl
        'DrawerPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
          :schema $ quote Impl
        'KeydownListenerMap $ %{} 'CodeEntry
          :code $ quote $ deftrait KeydownListenerMap
            .get $ Fn KeydownListenerMap respo.dom/DomElement $ ->
              JsNullish $ Fn browser/EventHost (-> Unit) (:features :io :js-ffi :state)
            .set $ Fn KeydownListenerMap respo.dom/DomElement
              Fn browser/EventHost (-> Unit) (:features :io :js-ffi :state)
              -> KeydownListenerMap
            .delete $ Fn KeydownListenerMap respo.dom/DomElement $ -> Bool
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ModalActions $ %{} 'CodeEntry
          :code $ quote $ deftrait ModalActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> R) (:features :io :state)
              -> R
              :generics R
              :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> R) (:features :io :state)
              -> R
              :generics R
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :schema $ quote Trait
        'ModalMenuActions $ %{} 'CodeEntry
          :code $ quote $ deftrait ModalMenuActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :schema $ quote Trait
        'ModalMenuOptions $ %{} 'CodeEntry $ :code
          quote $ deftype ModalMenuOptions schema/ModalMenuOptions
        'ModalMenuPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum ModalMenuPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :bound respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo.schema/States
            :impls ModalMenuActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'ModalMenuPluginState:ModalMenuActions $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalMenuPluginState ModalMenuActions
            .render $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
            .show $ fn (self d!)
              fn-type $ Fn ModalMenuPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state true) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state true) d!
            .close $ fn (self d!)
              fn-type $ Fn ModalMenuPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state false) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state false) d!
            .show? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
          :schema $ quote Impl
        'ModalMenuPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalMenuPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
          :schema $ quote Impl
        'ModalOptions $ %{} 'CodeEntry $ :code
          quote $ deftype ModalOptions schema/ModalOptions
        'ModalPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum ModalPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :bound respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo.schema/States
            :impls ModalActions hooks/RespoPlugin hooks/OverlayOps
          :schema $ quote EnumDef
        'ModalPluginState:ModalActions $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalPluginState ModalActions
            .render $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
            .show show-modal!
            .close close-modal!
            .show? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |preserves-dispatch-return-and-visibility)
            :code $ quote $ let
                cursor $ [] :modal-contract
                plugin $ modal-actions-plugin :plugin
                  respo.schema/Component :name :modal-contract :effects ([]) :listeners ([]) :tree None
                  , cursor $ {}
                calls $ ref $ assert-type ([]) (List *dispatch-op)
                dispatch! $ fn (op)
                  fn-type $ Fn *dispatch-op $ -> Number
                  reset! calls $ .append @calls op
                  , 42
                unit-dispatch! $ fn (op)
                  fn-type $ Fn *dispatch-op $ -> Unit
                  , &unit
              assert= 42 $ .show plugin dispatch!
              assert= 42 $ .close plugin dispatch!
              assert= 2 $ .len @calls
              match
                .unwrap $ first @calls
                (:states received-cursor received-state)
                  do (assert= cursor received-cursor)
                    assert= (Some true) (read-field received-state :show?)
                _ $ assert= true false
              match
                .unwrap $ last @calls
                (:states received-cursor received-state)
                  do (assert= cursor received-cursor)
                    assert= (Some false) (read-field received-state :show?)
                _ $ assert= true false
              assert= &unit $ .show plugin unit-dispatch!
              assert= &unit $ .close plugin unit-dispatch!
            :tags $ #{} :regression :unit
        'ModalPluginState:OverlayOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalPluginState hooks/OverlayOps
            .open? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
            .open! $ fn (self d!)
              fn-type $ Fn ModalPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state true) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state true) d!
            .close! $ fn (self d!)
              fn-type $ Fn ModalPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor (modal-updated-state state false) d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state false) d!
            .toggle! $ fn (self d!)
              fn-type $ Fn ModalPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  hooks/dispatch-state! ({}) cursor
                    modal-updated-state state $ not $ modal-visible? state
                    , d!
                (:bound _node cursor state bound-states)
                  hooks/dispatch-state! bound-states cursor
                    modal-updated-state state $ not $ modal-visible? state
                    , d!
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |polymorphic-bind-states-op-overlay-and-ui)
            :code $ quote $ let
                *dispatched $ ref $ assert-type ([]) (List *dispatch-op)
                d! $ fn (op)
                  fn-type $ Fn *dispatch-op (-> Unit) (:features :state)
                  reset! *dispatched $ .append @*dispatched op
                  , &unit
                root-states $ hooks/bind-states-op ({})
                  fn (cursor next-state)
                    fn-type $ Fn (List respo.schema/CoordKey) schema/StateValue $ -> *dispatch-op
                    schema/Op :states (conj cursor :via-bound-op) next-state
                modal0 $ use-modal (>> root-states :modal)
                  -> (modal-options) (.with-title |BoundModal)
                drawer0 $ use-drawer (>> root-states :drawer)
                  -> (drawer-options) (.with-title |BoundDrawer)
              assert= false $ .open? modal0
              assert= (.render modal0) (.ui modal0)
              assert= (.render drawer0) (.ui drawer0)
              .open! modal0 d!
              .toggle! modal0 d!
              .open! drawer0 d!
              .close! drawer0 d!
              assert= 4 $ count @*dispatched
              match
                .unwrap $ first @*dispatched
                (:states path payload)
                  do
                    assert= ([] :modal :via-bound-op) path
                    assert= (Some true) (read-field payload :show?)
                _ $ raise "|expected bound :states op for modal .open!"
              match
                .unwrap $ last @*dispatched
                (:states path payload)
                  do
                    assert= ([] :drawer :via-bound-op) path
                    assert= (Some false) (read-field payload :show?)
                _ $ raise "|expected bound :states op for drawer .close!"
            :tags $ #{} :unit
        'ModalPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
          :schema $ quote Impl
        'PluginNodeCursorState $ %{} 'CodeEntry
          :code $ quote $ defenum PluginNodeCursorState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
          :schema $ quote EnumDef
        'PromptActions $ %{} 'CodeEntry
          :code $ quote $ deftrait PromptActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Fn String (-> R) (:features :io :state)
              -> Unit
              :generics R
              :features :io :state
            .ask! $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              , String
                Fn String
                  Fn *dispatch-op (-> Unit) (:features :io :state)
                  -> R
                  :features :io :state
                -> Unit
                :generics R
                :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :schema $ quote Trait
        'PromptBodyItem $ %{} 'CodeEntry
          :code $ quote $ defunion PromptBodyItem respo.schema/Effect respo.schema/Element
          :schema $ quote UnionDef
        'PromptEvent $ %{} 'CodeEntry
          :code $ quote $ defstruct PromptEvent (:text String) (:keycode Number) (:meta? Bool) (:ctrl? Bool)
          :schema $ quote StructDef
        'PromptKeyAction $ %{} 'CodeEntry
          :code $ quote $ defenum PromptKeyAction (:submit) (:close) (:ignore)
          :schema $ quote EnumDef
        'PromptOptions $ %{} 'CodeEntry $ :code
          quote $ deftype PromptOptions schema/PromptOptions
        'PromptPluginNodeCursorState $ %{} 'CodeEntry
          :code $ quote $ defenum PromptPluginNodeCursorState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :bound respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo.schema/States
            :impls PromptActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'PromptPluginNodeCursorState:PromptActions $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptPluginNodeCursorState PromptActions
            .render $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
            .show $ fn (self d! next-task)
              fn-type $ Fn PromptPluginNodeCursorState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn String (-> R) (:features :io :state)
                -> Unit
                :generics R
                :features :io :state
              match self
                (:plugin _node cursor state)
                  do
                    store-prompt-task! cursor $ as-prompt-task next-task
                    hooks/dispatch-state! ({}) cursor
                      &map:dissoc
                        &map:assoc (as-state-map state) :show? true
                        , :initial
                      , d!
                (:bound _node cursor state bound-states)
                  do
                    store-prompt-task! cursor $ as-prompt-task next-task
                    hooks/dispatch-state! bound-states cursor
                      &map:dissoc
                        &map:assoc (as-state-map state) :show? true
                        , :initial
                      , d!
            .ask! $ fn (self d! initial next-task)
              fn-type $ Fn PromptPluginNodeCursorState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn String
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> R
                    :features :io :state
                  -> Unit
                  :generics R
                  :features :io :state
              match self
                (:plugin _node cursor state)
                  do
                    store-dialog-task! cursor $ DialogTask :prompt $ fn (text inner-d!)
                      fn-type $ Fn String
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      next-task text inner-d!
                      , &unit
                    hooks/dispatch-state! ({}) cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :initial initial)
                      , d!
                (:bound _node cursor state bound-states)
                  do
                    store-dialog-task! cursor $ DialogTask :prompt $ fn (text inner-d!)
                      fn-type $ Fn String
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      next-task text inner-d!
                      , &unit
                    hooks/dispatch-state! bound-states cursor
                      -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :initial initial)
                      , d!
            .close $ fn (self d!)
              fn-type $ Fn PromptPluginNodeCursorState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self
                (:plugin _node cursor state)
                  do (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                    hooks/dispatch-state! ({}) cursor
                      &map:dissoc
                        &map:assoc (as-state-map state) :show? false
                        , :initial
                      , d!
                (:bound _node cursor state bound-states)
                  do (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                    hooks/dispatch-state! bound-states cursor
                      &map:dissoc
                        &map:assoc (as-state-map state) :show? false
                        , :initial
                      , d!
            .show? $ fn (self)
              match self
                (:plugin _node _cursor state) (modal-visible? state)
                (:bound _node _cursor state _bound) (modal-visible? state)
          :schema $ quote Impl
          :tests $ []
            %{} 'TestEntry (:name |stores-callback-across-render)
              :code $ quote $ let
                  cursor $ [] :action-test
                  plugin $ PromptPluginNodeCursorState :plugin
                    respo.schema/Component :name :test :effects ([]) :listeners ([]) :tree None
                    , cursor $ {}
                  next-task $ fn (text)
                    fn-type $ Fn String $ -> Unit
                    , &unit
                  d! $ fn (op)
                    fn-type $ Fn *dispatch-op $ -> Unit
                    , &unit
                do (.show plugin d! next-task)
                  is $
                    get @*prompt-tasks cursor
                    , .some?
                  clear-prompt-task! cursor
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |stateful-dispatch-for-plugins)
              :code $ quote $ let
                  cursor $ [] :effect-contract
                  node $ respo.schema/Component :name :effect-contract :effects ([]) :listeners ([]) :tree None
                  prompt $ PromptPluginNodeCursorState :plugin node cursor $ {}
                  menu $ ModalMenuPluginState :plugin node cursor $ {}
                  drawer $ DrawerPluginState :plugin node cursor $ {}
                  calls $ ref $ assert-type ([]) (List *dispatch-op)
                  dispatch! $ fn (op)
                    fn-type $ Fn *dispatch-op (-> Unit) (:features :state)
                    reset! calls $ .append @calls op
                    , &unit
                  on-prompt $ fn (text)
                    fn-type $ Fn String $ -> Unit
                    , &unit
                .show prompt dispatch! on-prompt
                .close prompt dispatch!
                .show menu dispatch!
                .close menu dispatch!
                .show drawer dispatch!
                .close drawer dispatch!
                assert= 6 $ .len @calls
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |polymorphic-ask-and-bind-states-op)
              :code $ quote $ let
                  *dispatched $ ref $ assert-type ([]) (List *dispatch-op)
                  *results $ ref $ assert-type ([]) (List String)
                  d! $ fn (op)
                    fn-type $ Fn *dispatch-op (-> Unit) (:features :state)
                    reset! *dispatched $ .append @*dispatched op
                    , &unit
                  root-states $ hooks/bind-states-op ({})
                    fn (cursor next-state)
                      fn-type $ Fn (List respo.schema/CoordKey) schema/StateValue $ -> *dispatch-op
                      schema/Op :states (conj cursor :tagged) next-state
                  alert-p $ use-alert (>> root-states :alert) (alert-options)
                  confirm-p $ use-confirm (>> root-states :confirm) (confirm-options)
                  prompt-p $ use-prompt (>> root-states :prompt)
                    -> (prompt-options) (.with-title |EditRow)
                assert= (.render alert-p) (.ui alert-p)
                assert= (.render confirm-p) (.ui confirm-p)
                assert= (.render prompt-p) (.ui prompt-p)
                .ask! alert-p d! "|Row archived" $ fn (_inner-d!)
                  fn-type $ Fn Dispatcher (-> Unit) (:features :state)
                  reset! *results $ .append @*results |alert-done
                  , &unit
                match
                  take-dialog-task! $ [] :alert
                  (:some dialog-task)
                    match dialog-task
                      (:alert task) (task d!)
                      _ $ raise "|expected :alert task"
                  (:none) (raise "|missing :alert task")
                .ask! confirm-p d! "|Delete row 7?" $ fn (confirmed? _inner-d!)
                  fn-type $ Fn Bool Dispatcher (-> Unit) (:features :state)
                  reset! *results $ .append @*results $ if confirmed? |confirmed-yes |confirmed-no
                  , &unit
                match
                  take-dialog-task! $ [] :confirm
                  (:some dialog-task)
                    match dialog-task
                      (:confirm task)
                        do (task true d!) (task false d!)
                      _ $ raise "|expected :confirm task"
                  (:none) (raise "|missing :confirm task")
                .ask! prompt-p d! |row-7-init $ fn (text _inner-d!)
                  fn-type $ Fn String Dispatcher (-> Unit) (:features :state)
                  reset! *results $ .append @*results text
                  , &unit
                match
                  take-dialog-task! $ [] :prompt
                  (:some dialog-task)
                    match dialog-task
                      (:prompt task) (task |row-7-edited d!)
                      _ $ raise "|expected :prompt task"
                  (:none) (raise "|missing :prompt task")
                assert= ([] |alert-done |confirmed-yes |confirmed-no |row-7-edited) @*results
                assert= 3 $ count @*dispatched
                match
                  .unwrap $ last @*dispatched
                  (:states path payload)
                    do
                      assert= ([] :prompt :tagged) path
                      assert= (Some true) (read-field payload :show?)
                      assert= (Some |row-7-init) (read-field payload :initial)
                  _ $ raise "|expected bound :states op for prompt .ask!"
              :tags $ #{} :unit
        'PromptPluginNodeCursorState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptPluginNodeCursorState hooks/RespoPlugin
            .ui $ fn (self)
              match self
                (:plugin node _cursor _state) node
                (:bound node _cursor _state _bound) node
          :schema $ quote Impl
        'TypedAlertPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum TypedAlertPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls AlertActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'TypedAlertPluginState:AlertActions $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedAlertPluginState AlertActions
            .render $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
            .show $ fn (self d! text)
              match self $
                :plugin _node cursor state state-op
                do (clear-dialog-task! cursor)
                  match text
                    (:some t)
                      do
                        d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text t)
                        , &unit
                    (:none)
                      do
                        d! $ state-op cursor $ &map:assoc (as-state-map state) :show? true
                        , &unit
            .ask! $ fn (self d! message callback)
              fn-type $ Fn TypedAlertPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> R
                    :features :io :state
                  -> Unit
                  :generics R
                  :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  store-dialog-task! cursor $ DialogTask :alert $ fn (inner-d!)
                    fn-type $ Fn
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    callback inner-d!
                    , &unit
                  d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text message)
                  , &unit
            .close $ fn (self d!)
              match self $
                :plugin _node cursor state state-op
                do (clear-dialog-task! cursor)
                  d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin _node _cursor state _state-op
                modal-visible? state
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |typed-alert-dispatch)
            :code $ quote $ let
                cursor $ [] :alert-contract
                state $ assert-type
                  {} (:show? false) (:legacy |keep)
                  Map respo.schema/CoordKey schema/StateValue
                convert $ fn (path payload)
                  fn-type $ Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
                  respo-alerts.schema/Op :states path payload
                plugin $ TypedAlertPluginState :plugin
                  respo.schema/Component :name :alert-contract :effects ([]) :listeners ([]) :tree None
                  , cursor state convert
                calls $ ref $ assert-type ([]) (List *dispatch-op)
                dispatch! $ fn (op)
                  fn-type $ Fn *dispatch-op $ -> Unit
                  reset! calls $ .append @calls op
                  , &unit
              .show plugin dispatch! $ Some |hello
              .show plugin dispatch! None
              .close plugin dispatch!
              assert= 3 $ .len @calls
              match
                .unwrap $ first @calls
                (:states path payload)
                  do (assert= cursor path)
                    assert= (Some true) (read-field payload :show?)
                    assert= (Some |hello) (read-field payload :text)
                    assert= (Some |keep) (read-field payload :legacy)
                _ $ assert= true false
              match
                .unwrap $ last @calls
                (:states path payload)
                  do (assert= cursor path)
                    assert= (Some false) (read-field payload :show?)
                    assert= (Some |keep) (read-field payload :legacy)
                _ $ assert= true false
            :tags $ #{} :regression :unit
        'TypedAlertPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedAlertPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
          :schema $ quote Impl
        'TypedConfirmPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum TypedConfirmPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls ConfirmActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'TypedConfirmPluginState:ConfirmActions $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedConfirmPluginState ConfirmActions
            .render $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
            .show $ fn (self d! next-task)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  store-prompt-task! cursor $ as-prompt-task $ fn (_ignored)
                    fn-type $ Fn String (-> Unit) (:features :io :state)
                    next-task
                  d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text |)
            .show-with-text $ fn (self d! text next-task)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn (-> Unit) (:features :io :state)
                  -> Unit
                  :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  store-prompt-task! cursor $ as-prompt-task $ fn (_ignored)
                    fn-type $ Fn String (-> Unit) (:features :io :state)
                    next-task
                  d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
            .ask! $ fn (self d! text callback)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn Bool
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> R
                    :features :io :state
                  -> Unit
                  :generics R
                  :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  store-dialog-task! cursor $ DialogTask :confirm $ fn (confirmed? inner-d!)
                    fn-type $ Fn Bool
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    callback confirmed? inner-d!
                    , &unit
                  d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                  d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
            .show? $ fn (self)
              match self $
                :plugin _node _cursor state _state-op
                modal-visible? state
          :schema $ quote Impl
        'TypedConfirmPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedConfirmPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
          :schema $ quote Impl
        'TypedDrawerState $ %{} 'CodeEntry
          :code $ quote $ defenum TypedDrawerState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls DrawerActions hooks/RespoPlugin hooks/OverlayOps
          :schema $ quote EnumDef
        'TypedDrawerState:DrawerActions $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedDrawerState DrawerActions
            .render $ fn (self)
              match self $
                :plugin node cursor state state-op
                , node
            .show $ fn (self d!)
              fn-type $ Fn TypedDrawerState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state true
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn TypedDrawerState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state state-op
                modal-visible? state
          :schema $ quote Impl
        'TypedDrawerState:OverlayOps $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedDrawerState hooks/OverlayOps
            .open? $ fn (self)
              match self $
                :plugin _node _cursor state _state-op
                modal-visible? state
            .open! $ fn (self d!)
              fn-type $ Fn TypedDrawerState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state true
                  , &unit
            .close! $ fn (self d!)
              fn-type $ Fn TypedDrawerState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state false
                  , &unit
            .toggle! $ fn (self d!)
              fn-type $ Fn TypedDrawerState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state
                    not $ modal-visible? state
                  , &unit
          :schema $ quote Impl
        'TypedDrawerState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedDrawerState hooks/RespoPlugin
            .ui $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
          :schema $ quote Impl
        'TypedModalMenuState $ %{} 'CodeEntry
          :code $ quote $ defenum TypedModalMenuState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls ModalMenuActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'TypedModalMenuState:ModalMenuActions $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedModalMenuState ModalMenuActions
            .render $ fn (self)
              match self $
                :plugin node cursor state state-op
                , node
            .show $ fn (self d!)
              fn-type $ Fn TypedModalMenuState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state true
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn TypedModalMenuState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state state-op
                modal-visible? state
          :schema $ quote Impl
        'TypedModalMenuState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedModalMenuState hooks/RespoPlugin
            .ui $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
          :schema $ quote Impl
        'TypedModalPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum TypedModalPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls ModalActions hooks/RespoPlugin hooks/OverlayOps
          :schema $ quote EnumDef
        'TypedModalPluginState:ModalActions $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedModalPluginState ModalActions
            .render $ fn (self)
              match self $
                :plugin node cursor state state-op
                , node
            .show $ fn (self d!)
              fn-type $ Fn TypedModalPluginState
                Fn *dispatch-op (-> R) (:features :io :state)
                -> R
                :generics R
                :features :io :state
              match self $
                :plugin node cursor state state-op
                d! $ state-op cursor $ modal-updated-state state true
            .close $ fn (self d!)
              fn-type $ Fn TypedModalPluginState
                Fn *dispatch-op (-> R) (:features :io :state)
                -> R
                :generics R
                :features :io :state
              match self $
                :plugin node cursor state state-op
                d! $ state-op cursor $ modal-updated-state state false
            .show? $ fn (self)
              match self $
                :plugin node cursor state state-op
                modal-visible? state
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |preserves-return-and-extra-state)
            :code $ quote $ let
                cursor $ [] :modal-contract
                state $ assert-type
                  {} (:show? false) (:legacy |keep)
                  Map respo.schema/CoordKey schema/StateValue
                convert $ fn (path payload)
                  fn-type $ Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
                  respo-alerts.schema/Op :states path payload
                plugin $ TypedModalPluginState :plugin
                  respo.schema/Component :name :modal-contract :effects ([]) :listeners ([]) :tree None
                  , cursor state convert
                calls $ ref $ assert-type ([]) (List *dispatch-op)
                dispatch! $ fn (op)
                  fn-type $ Fn *dispatch-op $ -> Number
                  reset! calls $ .append @calls op
                  , 42
              assert= 42 $ .show plugin dispatch!
              assert= 42 $ .close plugin dispatch!
              assert= 2 $ .len @calls
              match
                .unwrap $ first @calls
                (:states received-cursor received-state)
                  do (assert= cursor received-cursor)
                    assert= (Some true) (read-field received-state :show?)
                    assert= (Some |keep) (read-field received-state :legacy)
                _ $ assert= true false
              match
                .unwrap $ last @calls
                (:states received-cursor received-state)
                  do (assert= cursor received-cursor)
                    assert= (Some false) (read-field received-state :show?)
                    assert= (Some |keep) (read-field received-state :legacy)
                _ $ assert= true false
            :tags $ #{} :regression :unit
        'TypedModalPluginState:OverlayOps $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedModalPluginState hooks/OverlayOps
            .open? $ fn (self)
              match self $
                :plugin _node _cursor state _state-op
                modal-visible? state
            .open! $ fn (self d!)
              fn-type $ Fn TypedModalPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state true
                  , &unit
            .close! $ fn (self d!)
              fn-type $ Fn TypedModalPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state false
                  , &unit
            .toggle! $ fn (self d!)
              fn-type $ Fn TypedModalPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  d! $ state-op cursor $ modal-updated-state state
                    not $ modal-visible? state
                  , &unit
          :schema $ quote Impl
        'TypedModalPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedModalPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
          :schema $ quote Impl
        'TypedPromptPluginState $ %{} 'CodeEntry
          :code $ quote $ defenum TypedPromptPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls PromptActions hooks/RespoPlugin
          :schema $ quote EnumDef
        'TypedPromptPluginState:PromptActions $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedPromptPluginState PromptActions
            .render $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
            .show $ fn (self d! next-task)
              fn-type $ Fn TypedPromptPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn String (-> R) (:features :io :state)
                -> Unit
                :generics R
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  store-prompt-task! cursor $ as-prompt-task next-task
                  d! $ state-op cursor $ &map:dissoc (modal-updated-state state true) :initial
                  , &unit
            .ask! $ fn (self d! initial next-task)
              fn-type $ Fn TypedPromptPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn String
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> R
                    :features :io :state
                  -> Unit
                  :generics R
                  :features :io :state
              match self $
                :plugin _node cursor state state-op
                do
                  store-dialog-task! cursor $ DialogTask :prompt $ fn (text inner-d!)
                    fn-type $ Fn String
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    next-task text inner-d!
                    , &unit
                  d! $ state-op cursor $ &map:assoc (modal-updated-state state true) :initial initial
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn TypedPromptPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin _node cursor state state-op
                do (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                  d! $ state-op cursor $ &map:dissoc (modal-updated-state state false) :initial
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin _node _cursor state _state-op
                modal-visible? state
          :schema $ quote Impl
        'TypedPromptPluginState:RespoPlugin $ %{} 'CodeEntry
          :code $ quote $ defimpl TypedPromptPluginState hooks/RespoPlugin
            .ui $ fn (self)
              match self $
                :plugin node _cursor _state _state-op
                , node
          :schema $ quote Impl
        'alert-actions-plugin $ %{} 'CodeEntry
          :code $ quote $ def alert-actions-plugin AlertPluginState
          :schema $ quote EnumDef
        'alert-options $ %{} 'CodeEntry
          :code $ quote $ defn alert-options () (schema/alert-options)
          :schema $ quote $ Fn (-> schema/AlertOptions)
        'as-options-map $ %{} 'CodeEntry (:doc "|在选项开放边界校验为 Tag 键 map，nil 视为空。")
          :code $ quote $ defn as-options-map (value)
            if (nil? value)
              assert-type ({}) (Map Tag schema/OptionDataValue)
              match (try-struct->map value)
                (:some struct-map)
                  &map:fold-kv struct-map
                    assert-type ({}) (Map Tag schema/OptionDataValue)
                    fn (acc k v)
                      fn-type $ Fn (Map Tag schema/OptionDataValue) Tag Dynamic
                        -> $ Map Tag schema/OptionDataValue
                        :open :decode
                      match
                        try-decode-map-as v $ Option Dynamic
                        (:ok inner-opt)
                          match inner-opt
                            (:some inner-val)
                              match (try-decode-map-as inner-val schema/OptionDataValue)
                                (:ok dv) (&map:assoc acc k dv)
                                (:err _) acc
                            (:none) acc
                        (:err _)
                          match (try-decode-map-as v schema/OptionDataValue)
                            (:ok dv) (&map:assoc acc k dv)
                            (:err _) acc
                (:none)
                  match
                    try-decode-map-as value $ Map Dynamic Dynamic
                    (:ok m)
                      match
                        try-decode-map-as m $ Map Tag Dynamic
                        (:ok checked)
                          &map:fold-kv checked
                            assert-type ({}) (Map Tag schema/OptionDataValue)
                            fn (acc k v)
                              fn-type $ Fn (Map Tag schema/OptionDataValue) Tag Dynamic
                                -> $ Map Tag schema/OptionDataValue
                                :open :decode
                              match (try-decode-map-as v schema/OptionDataValue)
                                (:ok dv) (&map:assoc acc k dv)
                                (:err _) acc
                        (:err err)
                          raise $ str "|respo-alerts expected option keys as tags, got: " err
                    (:err _)
                      raise $ str "|respo-alerts expected options as a map, got: " $ data-kind value
          :schema $ quote $ Fn T
            -> $ Map Tag schema/OptionDataValue
            :generics T
            :open :decode
          :tests $ []
            %{} 'TestEntry (:expect-trap "|respo-alerts expected option keys as tags") (:name |rejects-non-tag-option-key)
              :code $ quote $ as-options-map
                {} $ |text |hello
              :tags $ #{} :unit
            %{} 'TestEntry (:name |nominal-options-and-emptyable)
              :code $ quote $ let
                  a0 $ alert-options
                  a1 $ -> (.empty a0) (.with-title |Notice) (.with-text "|Saved changes") (.with-button-text |Got-it)
                    .with-card-style $ {} $ :width 360
                    .with-backdrop-style $ {} $ :opacity (Some 0.4)
                  c1 $ -> (confirm-options) (.with-title |Confirm) (.with-text "|Delete item?") (.with-button-text |Delete)
                  p1 $ -> (prompt-options) (.with-title |Rename) (.with-text "|Enter name") (.with-placeholder "|Item name") (.with-initial |draft-1) (.with-button-text |Save)
                    .with-validator $ fn (s)
                      fn-type $ Fn String $ -> String
                      if (blank? s) |required |
                  m1 $ -> (modal-options) (.with-title |Details)
                    .with-card-style $ {} $ :width 480
                    .with-render $ fn (_close)
                      fn-type $ Fn CloseFn $ -> respo.schema/NodeValue
                      <> |body
                  d1 $ -> (drawer-options) (.with-title |Inspector)
                    .with-backdrop-style $ {} $ :padding 8
                    .with-render $ fn (_close)
                      fn-type $ Fn CloseFn $ -> respo.schema/NodeValue
                      <> |drawer-body
                  mm1 $ -> (modal-menu-options) (.with-title |Actions)
                    .with-items $ [] $ schema/MenuItem :item :a |Alpha
                  am $ as-options-map a1
                  pm $ as-options-map p1
                assert= ({})
                  as-options-map $ .empty a1
                assert= ({})
                  as-options-map $ .empty c1
                assert= (Some "|Saved changes") (read-field am :text)
                assert= (Some |Got-it) (read-field am :confirm-text)
                assert=
                  {} $ :width 360
                  read-style a1 :card-style
                assert=
                  {} $ :opacity $ Some 0.4
                  read-style a1 :backdrop-style
                assert= (Some "|Item name") (read-field pm :placeholder)
                assert= (Some |draft-1) (read-field pm :initial)
                assert= (Some |Save) (read-field pm :button-text)
                assert= |required $ validate-prompt-text p1 |
                assert= | $ validate-prompt-text p1 |ok
                assert= (Some |Details) (read-field m1 :title)
                assert= (Some |Inspector) (read-field d1 :title)
                assert= 1 $ count $ read-menu-items mm1
              :tags $ #{} :unit
        'as-prompt-task $ %{} 'CodeEntry (:doc "|把调用方提供的开放回调适配为接收文本的提示任务。")
          :code $ quote $ defn as-prompt-task (f)
            fn (text)
              fn-type $ Fn String (-> Unit) (:features :io :state)
              f text
              , &unit
          :schema $ quote $ Fn
            Fn String (-> R) (:features :io :state)
            -> $ Fn String (-> Unit) (:features :io :state)
            :generics R
        'as-state-map $ %{} 'CodeEntry (:doc "|在组件状态的开放边界确认其为 map。")
          :code $ quote $ defn as-state-map (value)
            match
              try-decode-map-as value $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
              (:ok m) m
              (:err err)
                match
                  try-decode-map-as value $ Map respo.schema/CoordKey EdnValue
                  (:ok m)
                    decode-map-as
                      &map:fold-kv m (&map:empty m)
                        fn (acc k v)
                          match v
                            (:nil) acc
                            _ $ &map:assoc acc k v
                      Map respo.schema/CoordKey respo-alerts.schema/StateValue
                  (:err _)
                    raise $ str "|respo-alerts expected component state as a map, got: " err
          :schema $ quote $ Fn State
            -> $ Map respo.schema/CoordKey schema/StateValue
            :generics State
            :open :decode
        'call-modal-menu-result! $ %{} 'CodeEntry
          :doc "|Invoke the modal menu :on-result callback after verifying it is a function."
          :code $ quote $ defn call-modal-menu-result! (options result d!)
            let
                on-result $ match (try-struct->map options)
                  (:some m)
                    match (get m :on-result)
                      (:some field-val)
                        match
                          try-decode-map-as field-val $ Option Dynamic
                          (:ok inner-opt)
                            match inner-opt
                              (:some cb) cb
                              (:none) false
                          (:err _) field-val
                      (:none) false
                  (:none)
                    match
                      try-decode-map-as options $ Map Dynamic Dynamic
                      (:ok m)
                        match (get m :on-result)
                          (:some v) v
                          (:none) false
                      (:err _) false
              if (fn? on-result)
                do (on-result result d!) &unit
                raise "|modal menu expects :on-result to be a function"
          :schema $ quote $ Fn Options (JsNullish schema/MenuItem)
            Fn *dispatch-op (-> Unit) (:features :io :state)
            -> Unit
            :generics Options
            :features :io :state
            :open :decode
        'clear-dialog-task! $ %{} 'CodeEntry
          :code $ quote $ defn clear-dialog-task! (cursor)
            reset! *dialog-tasks $ &map:dissoc @*dialog-tasks cursor
            , &unit
          :schema $ quote $ Fn (List respo.schema/CoordKey) (-> Unit) (:features :state)
        'clear-prompt-task! $ %{} 'CodeEntry
          :code $ quote $ defn clear-prompt-task! (cursor)
            reset! *prompt-tasks $ &map:dissoc @*prompt-tasks cursor
            , &unit
          :schema $ quote $ Fn (List respo.schema/CoordKey) (-> Unit) (:features :state)
        'close-modal! $ %{} 'CodeEntry
          :code $ quote $ defn close-modal! (self d!)
            fn-type $ Fn ModalPluginState
              Fn *dispatch-op (-> R) (:features :io :state)
              -> R
              :generics R
              :features :io :state
              :open :decode
            match self
              (:plugin _node cursor state)
                d! $ hooks/build-states-op ({}) cursor $ modal-updated-state state false
              (:bound _node cursor state bound-states)
                d! $ hooks/build-states-op bound-states cursor $ modal-updated-state state false
          :schema $ quote $ Fn ModalPluginState
            Fn *dispatch-op (-> R) (:features :io :state)
            -> R
            :generics R
            :features :io :state
            :open :decode
        'comp-alert-modal $ %{} 'CodeEntry
          :doc "||Alert modal component. Shows a simple message dialog with a confirm button. Used internally by use-alert hook."
          :code $ quote $ defcomp comp-alert-modal (options show? on-read! on-close!)
            []
              effect-focus (str |. schema/confirm-button-name) show?
              effect-fade show?
              create-list-element :div
                {} $ :style $ {} (:position :absolute)
                if show?
                  [] $ [] 0 $ div
                    {}
                      :class-name $ join-classes ([] css/fullscreen css/center style-modal-backdrop) (read-field-list options :backdrop-class)
                      :style $ read-style options :backdrop-style
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :js-ffi :state
                        let
                            event $ :event e
                          if (js-present? event)
                            browser/event-stop-propagation! $ browser/event-host event
                            , &unit
                          on-close! d!
                          on-read! (event-fields e) d!
                        , &unit
                    div
                      {}
                        :class-name $ join-classes ([] style-modal-card css/global css/column) (read-field-list options :card-class)
                        :style $ read-style options :card-style
                        :on-click $ fn (e d!) &unit
                      div ({})
                        <> $ read-text options :text |Alert!
                      space-y 8
                      div
                        {} $ :class-name css/row-parted
                        span $ {}
                        button
                          {}
                            :class-name $ join-classes ([] css/button schema/confirm-button-name) (read-field-list options :confirm-class)
                            :style $ read-style options :confirm-style
                            :on-click $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :js-ffi :state
                              on-close! d!
                              on-read! (event-fields e) d!
                              , &unit
                          <> $ read-text options :confirm-text |Read
                    comp-esc-listener show? on-close!
                  []
          :examples $ [] $ quote
            comp-alert-modal
              {} $ :text "|Hello World"
              , show? on-read! on-close!
          :schema $ quote $ Fn Options Bool
            Fn (Map Tag schema/EventDataValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options
            :features :js-ffi
        'comp-confirm-modal $ %{} 'CodeEntry
          :doc "||Confirm modal component. Shows a dialog with confirm and cancel buttons. Used internally by use-confirm hook."
          :code $ quote $ defcomp comp-confirm-modal (options show? on-confirm! on-close!)
            []
              effect-focus (str |. schema/confirm-button-name) show?
              effect-fade show?
              create-list-element :div
                {} $ :style $ {} (:position :absolute)
                if show?
                  [] $ [] 0 $ div
                    {}
                      :class-name $ join-classes ([] css/fullscreen css/center style-modal-backdrop) (read-field-list options :backdrop-class)
                      :style $ read-style options :backdrop-style
                      :on-click $ dispatch-fn (e d!) (on-close! d!)
                    div
                      {}
                        :class-name $ join-classes ([] css/global css/column style-modal-card) (read-field-list options :card-class)
                        :style $ read-style options :card-style
                        :on-click $ fn (e d!) &unit
                      div ({})
                        <> $ read-text options :text |Confirm?
                      space-y 8
                      div
                        {} $ :class-name css/row-parted
                        span $ {}
                        button $ {}
                          :class-name $ join-classes ([] css/button schema/confirm-button-name) (read-field-list options :confirm-class)
                          :on-click $ dispatch-fn (e d!)
                            let
                                event $ event-fields e
                              if (contains? event :type)
                                do (on-confirm! event d!) (on-close! d!)
                                raise "|Confirm event requires :type"
                          :inner-text $ read-text options :confirm-text |Confirm
                    comp-esc-listener show? on-close!
                  []
          :examples $ [] $ quote
            comp-confirm-modal
              {} $ :text "|Are you sure?"
              , show? on-confirm! on-close!
          :schema $ quote $ Fn Options Bool
            Fn (Map Tag schema/EventDataValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options
            :features :js-ffi
            :open :decode
        'comp-drawer $ %{} 'CodeEntry
          :doc "||Drawer component. Renders a sliding panel from the side with custom content via :render function in options."
          :code $ quote $ defcomp comp-drawer (options show? on-close)
            [] (effect-slide show?)
              create-list-element :div
                {} $ :style $ &merge
                  assert-type
                    {} $ :position :absolute
                    Map Tag respo-ui.schema/InlineStyleValue
                  read-style options :container-style
                if show?
                  [] $ [] 0 $ div
                    {}
                      :class-name $ join-classes ([] css/fullscreen style-drawer-backdrop) (read-field-list options :backdrop-class)
                      :style $ read-style options :backdrop-style
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :js-ffi :state
                        let
                            event $ :event e
                          if (js-present? event)
                            browser/event-stop-propagation! $ browser/event-host event
                            , &unit
                          on-close d!
                    create-list-element :div
                      {}
                        :class-name $ join-classes ([] css/global css/column style-drawer-card) (read-field-list options :card-class)
                        :style $ &merge
                          &merge
                            assert-type
                              {} $ :padding 0
                              Map Tag respo-ui.schema/InlineStyleValue
                            read-style options :style
                          read-style options :card-style
                        :on-click $ fn (e d!) &unit
                      concat
                        match (read-field options :title)
                          (:some title)
                            assert-type
                              [] $ [] 0 $ div
                                {} $ :class-name $ join-classes ([] css/center css/font-fancy! style-modal-title) ([])
                                <> $ read-text-value title
                              List $ Tuple Number respo.schema/NodeValue
                          (:none)
                            assert-type ([])
                              List $ Tuple Number respo.schema/NodeValue
                        assert-type
                          [] $ [] 1 $ render-modal-body options on-close
                          List $ Tuple Number respo.schema/NodeValue
                    comp-esc-listener show? on-close
                  []
          :examples $ [] $ quote
            comp-drawer
              {} (:title |Settings)
                :render $ fn (on-close)
                  div ({}) (<> |Content)
              , show? on-close
          :schema $ quote $ Fn Options Bool
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options
            :features :js-ffi
        'comp-esc-listener $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-esc-listener (show? on-close!)
            [] (effect-keydown)
              div $ {}
                :style $ {} $ :position :absolute
                :on-keydown $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  on-close! d!
          :schema $ quote $ Fn Bool
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
        'comp-modal $ %{} 'CodeEntry
          :doc "||Modal component. Renders a modal dialog with custom content via :render function in options."
          :code $ quote $ defcomp comp-modal (options show? on-close)
            [] (effect-fade show?)
              create-list-element :div
                {} $ :style $ &merge
                  assert-type
                    {} $ :position :absolute
                    Map Tag respo-ui.schema/InlineStyleValue
                  read-style options :container-style
                if show?
                  [] $ [] 0 $ div
                    {}
                      :class-name $ join-classes ([] css/fullscreen css/center style-modal-backdrop) (read-field-list options :backdrop-class)
                      :style $ read-style options :backdrop-style
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :js-ffi :state
                        let
                            event $ :event e
                          if (js-present? event)
                            browser/event-stop-propagation! $ browser/event-host event
                            , &unit
                          on-close d!
                    create-list-element :div
                      {}
                        :class-name $ join-classes ([] css/global css/column style-modal-card) (read-field-list options :card-class)
                        :style $ &merge
                          &merge
                            assert-type
                              {} $ :padding 0
                              Map Tag respo-ui.schema/InlineStyleValue
                            read-style options :style
                          read-style options :card-style
                        :on-click $ fn (e d!) &unit
                      concat
                        match (read-field options :title)
                          (:some title)
                            assert-type
                              [] $ [] 0 $ div
                                {} $ :class-name $ join-classes ([] css/center css/font-fancy! style-modal-title) ([])
                                <> $ read-text-value title
                              List $ Tuple Number respo.schema/NodeValue
                          (:none)
                            assert-type ([])
                              List $ Tuple Number respo.schema/NodeValue
                        assert-type
                          [] $ [] 1 $ render-modal-body options on-close
                          List $ Tuple Number respo.schema/NodeValue
                    comp-esc-listener show? on-close
                  []
          :examples $ [] $ quote
            comp-modal
              {} (:title |Dialog)
                :render $ fn (on-close)
                  div ({}) (<> |Content)
              , show? on-close
          :schema $ quote $ Fn Options Bool
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options
            :features :js-ffi
        'comp-modal-menu $ %{} 'CodeEntry
          :doc "|Modal menu component. Shows a modal dialog with a list of selectable items defined via `:items` (either `respo-alerts.schema/MenuItem` or Maps `{:value v :display d}` normalized to `MenuItem :item`). `on-select!` receives `(result d!)` where `result` is `JsNullish respo-alerts.schema/MenuItem`: clicking a normal item passes `MenuItem :item value display`, whereas clicking the title-bar `Clear` button passes `nil`."
          :code $ quote $ defcomp comp-modal-menu (options show? on-close! on-select!)
            create-list-element :div ({})
              if show?
                [] $ [] 0 $ div
                  {}
                    :class-name $ join-classes ([] css/fullscreen css/center style-modal-backdrop) (read-field-list options :backdrop-class)
                    :style $ read-style options :backdrop-style
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :js-ffi :state
                      let
                          event $ :event e
                        if (js-present? event)
                          browser/event-stop-propagation! $ browser/event-host event
                          , &unit
                        on-close! d!
                  create-list-element :div
                    {}
                      :class-name $ join-classes ([] css/global css/column style-modal-card) (read-field-list options :card-class)
                      :style $ merge-optional-styles
                        {} $ :padding 0
                        read-style options :style
                      :on-click $ fn (e d!) &unit
                    concat
                      match (read-field options :title)
                        (:some title)
                          [] $ [] 0 $ div
                            {}
                              :class-name $ join-classes ([] css/row-parted css/font-fancy!) ([])
                              :style $ {} (:padding "|4px 8px")
                                :color $ hsl 0 0 70
                            span $ {}
                            <> $ read-text-value title
                            span $ {} (:inner-text |Clear) (:class-name style-clear)
                              :on-click $ fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn *dispatch-op (-> Unit) (:features :io :state)
                                  -> Unit
                                  :features :io :state
                                on-select!
                                  assert-type nil $ JsNullish schema/MenuItem
                                  , d!
                        (:none)
                          assert-type ([])
                            List $ Tuple Number respo.schema/Element
                      [] $ [] 1 $ list-> ({})
                        map (read-menu-items options)
                          fn (item)
                            fn-type $ Fn schema/MenuItem $ -> (Tuple respo.schema/CoordKey respo.schema/Element)
                            match item $
                              :item v l
                              [] v $ div
                                {} (:class-name style-menu-item)
                                  :on-click $ fn (e d!)
                                    fn-type $ Fn respo.schema/RespoEvent
                                      Fn *dispatch-op (-> Unit) (:features :io :state)
                                      -> Unit
                                      :features :io :state
                                    on-select!
                                      assert-type item $ JsNullish schema/MenuItem
                                      , d!
                                match l
                                  (String label-text)
                                    assert-type (<> label-text) respo.schema/NodeValue
                                  (respo.schema/Element el) (assert-type el respo.schema/NodeValue)
                                  (respo.schema/Component comp) (assert-type comp respo.schema/NodeValue)
                  comp-esc-listener show? on-close!
                []
          :examples $ [] $ quote
            comp-modal-menu
              {} (:title |Choose)
                :items $ [] (:: :item |a |A) (:: :item |b |B)
              , show? on-close! $ fn (result d!)
                if (js-nullish? result) (println |cleared)
                  match result
                    (:item value display) (println |selected: value display)
                    _ &unit
          :schema $ quote $ Fn Options Bool
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn (JsNullish schema/MenuItem)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options
            :features :js-ffi
        'comp-prompt-modal $ %{} 'CodeEntry
          :doc "||Prompt modal component. Shows a dialog with text input field and validation. Used internally by use-prompt hook."
          :code $ quote $ defcomp comp-prompt-modal (states options show? on-finish! on-close!)
            prompt-modal-body states options show? on-finish! on-close! $ fn (cursor payload d!) (hooks/dispatch-state! states cursor payload d!)
          :examples $ [] $ quote
            comp-prompt-modal states
              {} (:text "|Enter name") (:placeholder |name)
              , show? on-finish! on-close!
          :schema $ quote $ Fn State Options Bool
            Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> R
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics State Options R
            :features :io :js-ffi :state
        'comp-prompt-modal-initial $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-prompt-modal-initial (states options initial-override show? on-finish! on-close!)
            prompt-modal-body-initial states options initial-override show? on-finish! on-close! $ fn (cursor payload d!) (hooks/dispatch-state! states cursor payload d!)
          :schema $ quote $ Fn State Options (Option String) Bool
            Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> R
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics State Options R
            :features :io :js-ffi :state
        'comp-prompt-modal-with $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-prompt-modal-with (states options show? on-finish! on-close! write-state!) (prompt-modal-body states options show? on-finish! on-close! write-state!)
          :schema $ quote $ Fn State Options Bool
            Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> R
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics State Options R
            :features :io :js-ffi :state
        'comp-prompt-modal-with-initial $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-prompt-modal-with-initial (states options initial-override show? on-finish! on-close! write-state!) (prompt-modal-body-initial states options initial-override show? on-finish! on-close! write-state!)
          :schema $ quote $ Fn State Options (Option String) Bool
            Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> R
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics State Options R
            :features :io :js-ffi :state
        'confirm-actions-plugin $ %{} 'CodeEntry
          :code $ quote $ def confirm-actions-plugin ConfirmPluginState
          :schema $ quote EnumDef
        'confirm-options $ %{} 'CodeEntry
          :code $ quote $ defn confirm-options () (schema/confirm-options)
          :schema $ quote $ Fn (-> schema/ConfirmOptions)
        'drawer-actions-plugin $ %{} 'CodeEntry
          :code $ quote $ def drawer-actions-plugin DrawerPluginState
          :schema $ quote EnumDef
        'drawer-options $ %{} 'CodeEntry
          :code $ quote $ defn drawer-options () (schema/drawer-options)
          :schema $ quote $ Fn (-> schema/DrawerOptions)
        'effect-fade $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-fade (show?) (action el at-place?)
            match action
              :before-update $ if show?
                match
                  browser/element-first-child $ browser/element-host el
                  (:none) &unit
                  (:some target)
                    let
                        cloned $ browser/element-clone target true
                        card-option $ browser/element-first-child cloned
                      browser/document-append-body! cloned
                      browser/set-timeout!
                        fn () (browser/element-set-style! cloned |opacity |0)
                          match card-option
                            (:none) &unit
                            (:some card)
                              do (browser/element-set-style! card |transitionDuration |240ms) (browser/element-set-style! card |transform "|scale(0.94) translate(0px,-20px)")
                          , &unit
                        , 10
                      browser/set-timeout!
                        fn () $ browser/element-remove! cloned
                        , 240
                      , &unit
                , &unit
              :update $ if show?
                match
                  browser/element-first-child $ browser/element-host el
                  (:none) &unit
                  (:some target)
                    let
                        card-option $ browser/element-first-child target
                      browser/element-set-style! target |opacity |0
                      match card-option
                        (:none) &unit
                        (:some card) (browser/element-set-style! card |transform "|scale(0.94) translate(0px,-20px)")
                      browser/set-timeout!
                        fn () (browser/element-set-style! target |transitionDuration |240ms) (browser/element-set-style! target |opacity |1)
                          match card-option
                            (:none) &unit
                            (:some card)
                              do (browser/element-set-style! card |transitionDuration |240ms) (browser/element-set-style! card |transform "|scale(1) translate(0px,0px)")
                          , &unit
                        , 10
                      , &unit
                , &unit
              _ &unit
          :schema $ quote $ Fn Bool (-> respo.schema/Effect) (:features :js-ffi)
        'effect-focus $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-focus (query show?) (action el at-place?)
            match action
              :update $ if show? (focus-element! query) &unit
              _ &unit
          :schema $ quote $ Fn String Bool (-> respo.schema/Effect) (:features :js-ffi)
        'effect-keydown $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-keydown () (action el at?)
            match action
              :mount $ let
                  listener $ fn (event)
                    fn-type $ Fn browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                    if
                      =
                        browser/keyboard-event-key $ browser/keyboard-event-host event
                        , |Escape
                      &let
                        _dispatched $ browser/element-dispatch-event! (browser/element-host el) (browser/mouse-event-from-event event)
                        , &unit
                      , &unit
                browser/add-event-listener! |keydown listener
                match keydown-listeners
                  (:some store)
                    &let
                      _ $ store .set el listener
                      , &unit
                  (:none) &unit
                , &unit
              :unmount $ match keydown-listeners
                (:some store)
                  match
                    js-nullish->option $ store .get el
                    (:some listener)
                      do (browser/remove-event-listener! |keydown listener)
                        &let
                          _ $ store .delete el
                          , &unit
                        , &unit
                    (:none) &unit
                (:none) &unit
              _ &unit
          :schema $ quote $ Fn (-> respo.schema/Effect) (:features :js-ffi)
        'effect-select $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-select (query show?) (action el *local)
            match action
              :update $ if show? (select-element! query) &unit
              _ &unit
          :schema $ quote $ Fn String Bool (-> respo.schema/Effect) (:features :js-ffi)
        'effect-slide $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-slide (show?) (action el at-place?)
            match action
              :before-update $ if show?
                match
                  browser/element-first-child $ browser/element-host el
                  (:none) &unit
                  (:some target)
                    let
                        cloned $ browser/element-clone target true
                        card-option $ browser/element-first-child cloned
                      browser/document-append-body! cloned
                      browser/set-timeout!
                        fn () (browser/element-set-style! cloned |opacity |0)
                          match card-option
                            (:none) &unit
                            (:some card)
                              do (browser/element-set-style! card |transitionDuration |240ms) (browser/element-set-style! card |transform "|translate(100%,0px)")
                          , &unit
                        , 10
                      browser/set-timeout!
                        fn () $ browser/element-remove! cloned
                        , 240
                      , &unit
                , &unit
              :update $ if show?
                match
                  browser/element-first-child $ browser/element-host el
                  (:none) &unit
                  (:some target)
                    let
                        card-option $ browser/element-first-child target
                      browser/element-set-style! target |opacity |0
                      match card-option
                        (:none) &unit
                        (:some card) (browser/element-set-style! card |transform "|translate(100%,0px)")
                      browser/set-timeout!
                        fn () (browser/element-set-style! target |transitionDuration |240ms) (browser/element-set-style! target |opacity |1)
                          match card-option
                            (:none) &unit
                            (:some card)
                              do (browser/element-set-style! card |transitionDuration |240ms) (browser/element-set-style! card |transform "|translate(0px,0px)")
                          , &unit
                        , 10
                      , &unit
                , &unit
              _ &unit
          :schema $ quote $ Fn Bool (-> respo.schema/Effect) (:features :js-ffi)
        'event-fields $ %{} 'CodeEntry
          :doc "|At the raw DOM/legacy callback boundary, validate nominal RespoEvent or a Tag-key Map; retain legacy field semantics and rejection behavior."
          :code $ quote $ defn event-fields (event)
            match (try-struct->map event)
              (:some _)
                struct-match event
                  respo.schema/RespoEvent checked $ let
                      m0 $ assert-type
                        {} $ :type $ :type checked
                        Map Tag schema/EventDataValue
                      m1 $ match
                        js-nullish->option $ :value checked
                        (:some v)
                          match v
                            (String s) (&map:assoc m0 :value s)
                            (Number n) (&map:assoc m0 :value n)
                            (Bool b) (&map:assoc m0 :value b)
                            (Tag t) (&map:assoc m0 :value t)
                            (List _) m0
                        (:none) m0
                      m2 $ match
                        js-nullish->option $ :key-code checked
                        (:some v) (&map:assoc m1 :key-code v)
                        (:none) m1
                      m3 $ match
                        js-nullish->option $ :keycode checked
                        (:some v) (&map:assoc m2 :keycode v)
                        (:none) m2
                      m4 $ match
                        js-nullish->option $ :meta? checked
                        (:some v) (&map:assoc m3 :meta? v)
                        (:none) m3
                      m5 $ match
                        js-nullish->option $ :ctrl? checked
                        (:some v) (&map:assoc m4 :ctrl? v)
                        (:none) m4
                    , m5
                  _ _ $ raise "|Expected RespoEvent at DOM boundary"
              (:none)
                match
                  try-decode-map-as event $ Map Tag schema/EventDataValue
                  (:ok m) m
                  (:err _)
                    let
                        raw $ decode-map-as event $ Map Tag EdnValue
                      decode-map-as
                        &map:fold-kv raw (&map:empty raw)
                          fn (acc k v)
                            match v
                              (:nil) acc
                              _ $ &map:assoc acc k v
                        Map Tag schema/EventDataValue
          :schema $ quote $ Fn Event
            -> $ Map Tag schema/EventDataValue
            :generics Event
            :features :js-ffi
            :open :decode
          :tags $ #{} :internal
        'extract-bound-states $ %{} 'CodeEntry
          :code $ quote $ defn extract-bound-states (states)
            match (read-field states :respo/state-op)
              (:some token)
                match token
                  (Number op-id)
                    hooks/bind-states-op-id ({}) op-id
                  _ $ assert-type ({}) respo.schema/States
              (:none)
                assert-type ({}) respo.schema/States
          :schema $ quote $ Fn State (-> respo.schema/States) (:generics State)
        'keydown-listeners $ %{} 'CodeEntry
          :code $ quote $ def keydown-listeners (make-keydown-listener-map)
          :schema $ quote $ Option KeydownListenerMap
        'legacy-truthy? $ %{} 'CodeEntry
          :code $ quote $ defn legacy-truthy? (value)
            if (js-nullish? value) false $ match (try-decode-map-as value Bool)
              (:ok b) b
              (:err _) true
          :schema $ quote $ Fn V (-> Bool) (:generics V) (:features :js-ffi) (:open :reflect)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-conditions)
            :code $ quote $ do
              assert= false $ legacy-truthy? $
                fn ()
                  fn-type $ Fn
                    -> $ JsNullish Number
                    :features :js-ffi
                  , nil
              assert= false $ legacy-truthy? &unit
              assert= false $ legacy-truthy? false
              assert= true $ legacy-truthy? true
              assert= true $ legacy-truthy? 0
              assert= true $ legacy-truthy? |
            :tags $ #{} :unit
        'library-smoke! $ %{} 'CodeEntry
          :doc "|Minimal library smoke entry without dev-only Reel dependency."
          :code $ quote $ defn library-smoke! ()
            let
                opts $ as-options-map $ {}
              comp-alert-modal opts false
                fn (e d!) &unit
                fn (d!) &unit
              comp-modal opts false $ fn (d!) &unit
              comp-drawer opts false $ fn (d!) &unit
              , &unit
          :schema $ quote $ Fn (-> Unit)
          :tests $ [] $ %{} 'TestEntry (:name |runs-without-reel)
            :code $ quote $ assert= &unit (library-smoke!)
            :tags $ #{} :unit
        'make-keydown-listener-map $ %{} 'CodeEntry
          :code $ quote $ defn make-keydown-listener-map ()
            try-js-cast (calcit.js/new js/WeakMap) KeydownListenerMap
          :schema $ quote $ Fn
            -> $ Option KeydownListenerMap
            :features :js-ffi
        'make-states-op $ %{} 'CodeEntry
          :doc "|Construct a :states dispatch operation compatible with the host :dispatch-op type slot for default alert plugins. Prefer use-*-with when passing an explicit app Op constructor."
          :code $ quote $ defn make-states-op (cursor payload)
            unsafe-coerce (respo-alerts.schema/Op :states cursor payload) *dispatch-op
          :schema $ quote $ Fn (List respo.schema/CoordKey) schema/StateValue (-> *dispatch-op) (:features :erased-cache) (:open :decode)
        'menu-items $ %{} 'CodeEntry
          :doc "|Validate the required list container without guessing the heterogeneous item payload or replacing invalid input with an empty list."
          :code $ quote $ defn menu-items (value)
            match
              try-decode-map-as value $ List Dynamic
              (:ok items)
                map items $ fn (info)
                  fn-type $ Fn Dynamic (-> schema/MenuItemInput) (:open :decode)
                  if (enum? info)
                    match info
                      (:item v l)
                        let
                            key $ decode-map-as v respo.schema/CoordKey
                            label $ match (try-decode-map-as l String)
                              (:ok s) (assert-type s schema/MenuItemLabel)
                              (:err _)
                                match
                                  respo.util.detect/render-node-value $ respo.util.detect/as-render-node l
                                  (respo.schema/Element el) (assert-type el schema/MenuItemLabel)
                                  (respo.schema/Component comp) (assert-type comp schema/MenuItemLabel)
                          schema/MenuItem :item key label
                      _ $ raise "|Unknown menu item"
                    match
                      try-decode-map-as info $ Map Tag Dynamic
                      (:ok item-map)
                        let
                            m0 $ assert-type ({}) (Map Tag schema/MenuItemFieldValue)
                            m1 $ match (get item-map :value)
                              (:some v)
                                &map:assoc m0 :value $ decode-map-as v respo.schema/CoordKey
                              (:none) m0
                            m2 $ match (get item-map :display)
                              (:some l)
                                &map:assoc m1 :display $ match (try-decode-map-as l String)
                                  (:ok s) (assert-type s schema/MenuItemFieldValue)
                                  (:err _)
                                    match
                                      respo.util.detect/render-node-value $ respo.util.detect/as-render-node l
                                      (respo.schema/Element el) (assert-type el schema/MenuItemFieldValue)
                                      (respo.schema/Component comp) (assert-type comp schema/MenuItemFieldValue)
                              (:none) m1
                          , m2
                      (:err _) (raise "|Unknown menu item")
              (:err _) (raise "|Menu items must be List")
          :schema $ quote $ Fn T
            -> $ List schema/MenuItemInput
            :generics T
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |mixed-items-preserved)
              :code $ quote $ let
                  items $ [] (respo-alerts.schema/MenuItem :item |a |A)
                    {} (:value :b) (:display |B)
                assert= items $ menu-items items
                assert= ([])
                  menu-items $ []
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap "|Menu items must be List") (:name |missing-and-invalid-containers-rejected)
              :code $ quote $ menu-items 42
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap "|Menu items must be List") (:name |rejects-map-container)
              :code $ quote $ menu-items ({})
              :tags $ #{} :unit
        'modal-actions-plugin $ %{} 'CodeEntry
          :code $ quote $ def modal-actions-plugin ModalPluginState
          :schema $ quote EnumDef
        'modal-menu-actions-plugin $ %{} 'CodeEntry
          :code $ quote $ def modal-menu-actions-plugin ModalMenuPluginState
          :schema $ quote EnumDef
        'modal-menu-options $ %{} 'CodeEntry
          :code $ quote $ defn modal-menu-options () (schema/modal-menu-options)
          :schema $ quote $ Fn (-> schema/ModalMenuOptions)
        'modal-node $ %{} 'CodeEntry
          :code $ quote $ defn modal-node (options state on-close)
            comp-modal options (modal-visible? state) on-close
          :schema $ quote $ Fn Options State
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options State
            :features :js-ffi
        'modal-options $ %{} 'CodeEntry
          :code $ quote $ defn modal-options () (schema/modal-options)
          :schema $ quote $ Fn (-> schema/ModalOptions)
        'modal-updated-state $ %{} 'CodeEntry
          :code $ quote $ defn modal-updated-state (state show?)
            &map:assoc (as-state-map state) :show? show?
          :schema $ quote $ Fn T Bool
            -> $ Map respo.schema/CoordKey schema/StateValue
            :generics T
            :open :decode
        'modal-visible? $ %{} 'CodeEntry
          :code $ quote $ defn modal-visible? (state) (read-bool state :show? false)
          :schema $ quote $ Fn T (-> Bool) (:generics T)
        'prompt-actions-plugin $ %{} 'CodeEntry
          :code $ quote $ def prompt-actions-plugin PromptPluginNodeCursorState
          :schema $ quote EnumDef
        'prompt-event-text $ %{} 'CodeEntry
          :code $ quote $ defn prompt-event-text (event)
            let
                event-info $ read-prompt-event event
              :text event-info
          :schema $ quote $ Fn (Map Tag Value) (-> String) (:generics Value) (:features :js-ffi)
          :tests $ []
            %{} 'TestEntry (:name |reads-respo-event-map)
              :code $ quote $ is
                = |hello $ prompt-event-text $ {} (:value |hello)
              :tags $ #{} :regression :unit
            %{} 'TestEntry (:name |defaults-missing-value)
              :code $ quote $ is
                = | $ prompt-event-text $ {}
              :tags $ #{} :regression :unit
        'prompt-key-action $ %{} 'CodeEntry
          :code $ quote $ defn prompt-key-action (event multiline?)
            fn-type $ Fn PromptEvent Bool $ -> PromptKeyAction
            if
              = 27 $ :keycode event
              PromptKeyAction :close
              if
                and
                  = 13 $ :keycode event
                  not= 229 $ :keycode event
                  or (not multiline?) (:meta? event) (:ctrl? event)
                PromptKeyAction :submit
                PromptKeyAction :ignore
          :schema $ quote $ Fn PromptEvent Bool (-> PromptKeyAction)
          :tests $ [] $ %{} 'TestEntry (:name |keyboard-matrix)
            :code $ quote $ let
                enter $ PromptEvent :text | :keycode 13 :meta? false :ctrl? false
                escape $ assoc enter :keycode 27
                composing $ assoc enter :keycode 229
              is $ match (prompt-key-action enter false)
                (:submit) true
                _ false
              is $ match (prompt-key-action enter true)
                (:ignore) true
                _ false
              is $ match
                prompt-key-action (assoc enter :meta? true) true
                (:submit) true
                _ false
              is $ match
                prompt-key-action (assoc enter :ctrl? true) true
                (:submit) true
                _ false
              is $ match (prompt-key-action escape false)
                (:close) true
                _ false
              is $ match (prompt-key-action composing false)
                (:ignore) true
                _ false
        'prompt-modal-body $ %{} 'CodeEntry
          :code $ quote $ defn prompt-modal-body (states options show? on-finish! on-close! write-state!) (prompt-modal-body-initial states options None show? on-finish! on-close! write-state!)
          :schema $ quote $ Fn State Options Bool
            Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> R
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> $ List PromptBodyItem
            :generics State Options R
            :features :io :js-ffi :state
            :open :decode
        'prompt-modal-body-initial $ %{} 'CodeEntry
          :code $ quote $ defn prompt-modal-body-initial (states options initial-override show? on-finish! on-close! write-state!)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data ({})
                initial $ match initial-override
                  (:some override-text) override-text
                  (:none) (read-text options :initial |)
                text $ read-text state :text initial
                check-submit! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  let
                      result $ validate-prompt-text options text
                    if
                      not $ blank? result
                      write-state! cursor
                        &map:assoc (as-state-map state) :failure result
                        , d!
                      do (on-finish! text d!) (on-close! d!)
                        write-state! cursor ({}) d!
              []
                effect-select (str |. schema/input-box-name) show?
                effect-fade show?
                create-list-element :div
                  {} $ :style $ {} (:position :absolute)
                  if show?
                    [] $ [] 0 $ div
                      {}
                        :class-name $ join-classes ([] css/fullscreen css/center style-modal-backdrop) (read-field-list options :backdrop-class)
                        :style $ &merge
                          assert-type
                            {} $ :line-height |32px
                            Map Tag respo-ui.schema/InlineStyleValue
                          read-style options :backdrop-style
                        :on-click $ fn (e d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn *dispatch-op (-> Unit) (:features :io :state)
                            -> Unit
                            :features :io :state
                          on-close! d!
                          write-state! cursor ({}) d!
                      div
                        {}
                          :class-name $ join-classes ([] css/global css/column style-modal-card) (read-field-list options :card-class)
                          :style $ read-style options :card-style
                          :on-click $ fn (e d!) &unit
                        div ({})
                          <> $ read-text options :text "|Type in text"
                        space-y 8
                        let
                            on-input! $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :state
                              write-state! cursor
                                &map:assoc (as-state-map state) :text $ :text $ read-dom-prompt-event e
                                , d!
                            on-keydown! $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :state
                              let
                                  event-info $ read-dom-prompt-event e
                                  action $ prompt-key-action event-info $ if
                                    let
                                        value $ read-field-or options :multiline? false
                                      respo-alerts.core/legacy-truthy? value
                                    , true false
                                match action
                                  (:submit)
                                    do
                                      .prevent-default! $ :event e
                                      check-submit! d!
                                  (:close)
                                    do (on-close! d!)
                                      write-state! cursor ({}) d!
                                  (:ignore) &unit
                                , &unit
                            placeholder-opt $ match (read-field options :placeholder)
                              (:some placeholder)
                                js-nullish->option $ prompt-placeholder placeholder
                              (:none) None
                            props $ DomProps :value (Some text) :on-input (Some on-input!) :on-keydown (Some on-keydown!) :placeholder placeholder-opt
                          if
                            let
                                value $ read-field-or options :multiline? false
                              respo-alerts.core/legacy-truthy? value
                            textarea $ struct-with props
                              :class-name $ Some $ join-classes ([] schema/input-box-name css/textarea) (read-field-list options :input-class)
                              :style $ Some $ &merge
                                assert-type
                                  {} (:width |100%) (:min-height 120) (:max-height |50vh)
                                  Map Tag respo-ui.schema/InlineStyleValue
                                read-style options :input-style
                            input $ struct-with props
                              :class-name $ Some $ join-classes ([] schema/input-box-name css/input) (read-field-list options :input-class)
                              :style $ Some $ &merge
                                assert-type
                                  {} $ :width |100%
                                  Map Tag respo-ui.schema/InlineStyleValue
                                read-style options :input-style
                        space-y 16
                        div
                          {} $ :class-name css/row-parted
                          let
                              failure $ read-text state :failure |
                            if
                              not $ blank? failure
                              span $ {}
                                :style $ &merge ui/flex $ {} (:color :red) (:line-height |20px)
                                :inner-text failure
                              span $ {}
                          button
                            {}
                              :class-name $ join-classes ([] css/button) (read-field-list options :confirm-class)
                              :on-click $ fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn *dispatch-op (-> Unit) (:features :io :state)
                                  -> Unit
                                  :features :io :state
                                check-submit! d!
                            <> $ read-text options :button-text |Finish
                      comp-esc-listener show? $ fn (d!)
                        fn-type $ Fn
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        on-close! d!
                        write-state! cursor ({}) d!
                    []
          :schema $ quote $ Fn State Options (Option String) Bool
            Fn String
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> R
              :features :io :state
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> $ List PromptBodyItem
            :generics State Options R
            :features :io :js-ffi :state
            :open :decode
        'prompt-options $ %{} 'CodeEntry
          :code $ quote $ defn prompt-options () (schema/prompt-options)
          :schema $ quote $ Fn (-> schema/PromptOptions)
        'prompt-placeholder $ %{} 'CodeEntry
          :doc "|Validate the optional String placeholder before constructing DOM props."
          :code $ quote $ defn prompt-placeholder (value)
            if (nil? value) nil $ match (try-decode-map-as value String)
              (:ok s) s
              (:err _) (raise "|Prompt placeholder must be String or nil")
          :schema $ quote $ Fn T
            -> $ JsNullish String
            :generics T
            :features :js-ffi
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |absent-remains-nil)
              :code $ quote $ assert=
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                prompt-placeholder $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
              :tags $ #{} :unit
            %{} 'TestEntry (:name |empty-string-preserved)
              :code $ quote $ assert= | (prompt-placeholder |)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |string-preserved)
              :code $ quote $ assert= |Example (prompt-placeholder |Example)
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap true) (:name |invalid-values-rejected)
              :code $ quote $ prompt-placeholder 42
              :tags $ #{} :unit
        'prompt-validation-error $ %{} 'CodeEntry
          :code $ quote $ defn prompt-validation-error (value)
            match (try-decode-map-as value 'String)
              (:ok s) s
              (:err _) |
          :schema $ quote $ Fn T (-> String) (:generics T) (:features :js-ffi)
          :tests $ []
            %{} 'TestEntry (:name |accepts-string)
              :code $ quote $ is
                = |Required $ prompt-validation-error |Required
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-absence)
              :code $ quote $ is
                = | $ prompt-validation-error $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
              :tags $ #{} :regression :unit
        'read-dom-prompt-event $ %{} 'CodeEntry
          :doc "|Read the concrete Respo event without converting it into a heterogeneous map."
          :code $ quote $ defn read-dom-prompt-event (event)
            match (try-struct->map event)
              (:some _)
                struct-match event
                  respo.schema/RespoEvent checked $ PromptEvent :text
                    match
                      try-decode-map-as (:value checked) 'String
                      (:ok raw) raw
                      (:err _) |
                    , :keycode
                      .unwrap-or
                        js-nullish->option $ :key-code checked
                        .unwrap-or
                          js-nullish->option $ :keycode checked
                          , 0
                      , :meta?
                        .unwrap-or
                          js-nullish->option $ :meta? checked
                          , false
                        , :ctrl? $ .unwrap-or
                          js-nullish->option $ :ctrl? checked
                          , false
                  _ _ $ raise "|Expected RespoEvent at DOM boundary"
              (:none)
                read-prompt-event $ event-fields event
          :schema $ quote $ Fn respo.schema/RespoEvent (-> PromptEvent) (:features :js-ffi) (:open :decode)
        'read-menu-items $ %{} 'CodeEntry
          :code $ quote $ defn read-menu-items (options)
            let
                raw-items $ match (try-struct->map options)
                  (:some m)
                    match (get m :items)
                      (:some items) items
                      (:none) (raise "|Menu items must be List")
                  (:none)
                    match
                      try-decode-map-as options $ Map Dynamic Dynamic
                      (:ok m)
                        match (get m :items)
                          (:some items) items
                          (:none) (raise "|Menu items must be List")
                      (:err _) (raise "|Menu items must be List")
              map (menu-items raw-items)
                fn (info)
                  match info
                    (schema/MenuItem item) item
                    (Map item-map)
                      let
                          v $ match (get item-map :value)
                            (:some val) (decode-map-as val respo.schema/CoordKey)
                            (:none) |
                          l $ match (get item-map :display)
                            (:some disp)
                              match disp
                                (String s) (assert-type s schema/MenuItemLabel)
                                (respo.schema/Element el) (assert-type el schema/MenuItemLabel)
                                (respo.schema/Component comp) (assert-type comp schema/MenuItemLabel)
                                (Number n)
                                  assert-type (str n) schema/MenuItemLabel
                                (Tag t)
                                  assert-type (str t) schema/MenuItemLabel
                            (:none) (assert-type | schema/MenuItemLabel)
                        schema/MenuItem :item v l
          :schema $ quote $ Fn Options
            -> $ List schema/MenuItem
            :generics Options
            :open :decode
        'read-on-read $ %{} 'CodeEntry
          :code $ quote $ defn read-on-read (options default-fn)
            let
                found $ match (try-struct->map options)
                  (:some m)
                    match (get m :on-read)
                      (:some field-val)
                        match
                          try-decode-map-as field-val $ Option Dynamic
                          (:ok inner-opt) inner-opt
                          (:err _) (Some field-val)
                      (:none) None
                  (:none)
                    match
                      try-decode-map-as options $ Map Dynamic Dynamic
                      (:ok m) (get m :on-read)
                      (:err _) None
              match found
                (:some cb)
                  if (fn? cb)
                    fn (e d!) (cb e d!) &unit
                    , default-fn
                (:none) default-fn
          :schema $ quote $ Fn Options
            Fn (Map Tag schema/EventDataValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> $ Fn (Map Tag schema/EventDataValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            :generics Options
            :open :decode
        'read-prompt-event $ %{} 'CodeEntry
          :code $ quote $ defn read-prompt-event (event)
            let
                raw-text $ read-field-or event :value false
                text $ match (try-decode-map-as raw-text 'String)
                  (:ok s) s
                  (:err _) |
                canonical-key $ read-field-or event :key-code false
                raw-key $ if (respo-alerts.core/legacy-truthy? canonical-key) canonical-key $ read-field-or event :keycode false
                keycode $ match (try-decode-map-as raw-key 'Number)
                  (:ok n) n
                  (:err _) 0
                raw-meta $ read-field-or event :meta? false
                meta? $ match (try-decode-map-as raw-meta 'Bool)
                  (:ok b) b
                  (:err _) false
                raw-ctrl $ read-field-or event :ctrl? false
                ctrl? $ match (try-decode-map-as raw-ctrl 'Bool)
                  (:ok b) b
                  (:err _) false
              PromptEvent :text text :keycode keycode :meta? meta? :ctrl? ctrl?
          :schema $ quote $ Fn (Map Tag Value) (-> PromptEvent) (:generics Value) (:features :js-ffi)
          :tests $ []
            %{} 'TestEntry (:name |reads-key-modifiers)
              :code $ quote $ let
                  event $ read-prompt-event $ {} (:value |hello) (:keycode 13) (:meta? true) (:ctrl? true)
                is $ = 13 $ :keycode event
                is $ :meta? event
                is $ :ctrl? event
            %{} 'TestEntry (:name |prefers-canonical-key-code)
              :code $ quote $ let
                  event $ read-prompt-event $ {} (:key-code 27) (:keycode 13)
                is $ = 27 $ :keycode event
        'read-state-cursor $ %{} 'CodeEntry
          :code $ quote $ defn read-state-cursor (states)
            decode-map-as
              read-field-or states :cursor $ []
              List respo.schema/CoordKey
          :schema $ quote $ Fn T
            -> $ List respo.schema/CoordKey
            :generics T
            :open :decode
        'read-style $ %{} 'CodeEntry
          :doc "|读取样式选项，nil 视为空 Map。沿原 guard 校验 Tag 键，每个值受检解码为 respo-ui.schema/InlineStyleValue（标量或 Option）；单属性 nil 应改为 Option :none。"
          :code $ quote $ defn read-style (options k)
            let
                found $ match (try-struct->map options)
                  (:some m)
                    match (get m k)
                      (:some field-val)
                        match
                          try-decode-map-as field-val $ Option Dynamic
                          (:ok inner-opt) inner-opt
                          (:err _) (Some field-val)
                      (:none) None
                  (:none)
                    match
                      try-decode-map-as options $ Map Dynamic Dynamic
                      (:ok m) (get m k)
                      (:err _) None
              match found
                (:none)
                  assert-type ({}) (Map Tag respo-ui.schema/InlineStyleValue)
                (:some value)
                  if (nil? value)
                    assert-type ({}) (Map Tag respo-ui.schema/InlineStyleValue)
                    match
                      try-decode-map-as value $ Map Dynamic Dynamic
                      (:ok m)
                        if
                          any? (.to-list m)
                            fn (pair)
                              nil? $ &list:nth pair 1
                          raise $ str "|respo-alerts style property at " k "| cannot be nil; use None"
                          decode-map-as m $ Map Tag respo-ui.schema/InlineStyleValue
                      (:err _)
                        raise $ str "|respo-alerts expected a style map at " k "|, got: " $ data-kind value
          :schema $ quote $ Fn T Tag
            -> $ Map Tag respo-ui.schema/InlineStyleValue
            :generics T
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |checked-inline-style-values)
              :code $ quote $ let
                  style $ {} (:color |red) (:padding 8) (:display :flex)
                    :opacity $ Some 0.5
                    :transform None
                assert= style $ read-style
                  {} $ :style style
                  , :style
                assert= ({})
                  read-style ({}) :style
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap true) (:name |rejects-bool-style-value)
              :code $ quote $ read-style
                {} $ :style $ {} (:color true)
                , :style
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap true) (:name |rejects-nil-style-value)
              :code $ quote $ read-style
                {} $ :style $ {} (:color |red)
                  :transform $
                    fn ()
                      fn-type $ Fn
                        -> $ JsNullish Number
                        :features :js-ffi
                      , nil
                , :style
              :tags $ #{} :unit
        'read-text $ %{} 'CodeEntry (:doc "|读取文本选项并校验为字符串，nil 时使用默认文本。")
          :code $ quote $ defn read-text (options k default-text)
            let
                v $ read-field-or options k default-text
              match (try-decode-map-as v String)
                (:ok s) s
                (:err _)
                  raise $ str "|respo-alerts expected text at " k "|, got: " $ data-kind v
          :schema $ quote $ Fn T Tag String (-> String) (:generics T) (:open :decode)
        'read-text-value $ %{} 'CodeEntry (:doc "|把可选的显示值转成文本，nil 为空字符串。")
          :code $ quote $ defn read-text-value (value)
            if (nil? value) | $ match (try-decode-map-as value String)
              (:ok s) s
              (:err _) (str value)
          :schema $ quote $ Fn T (-> String) (:generics T) (:open :decode)
        'render-modal-body $ %{} 'CodeEntry
          :code $ quote $ defn render-modal-body (options on-close)
            let
                found $ match (try-struct->map options)
                  (:some m)
                    match (get m :render)
                      (:some field-val)
                        match
                          try-decode-map-as field-val $ Option Dynamic
                          (:ok inner-opt) inner-opt
                          (:err _) (Some field-val)
                      (:none) None
                  (:none)
                    match
                      try-decode-map-as options $ Map Dynamic Dynamic
                      (:ok m)
                        match (get m :render)
                          (:some cb) (Some cb)
                          (:none) (get m :render-body)
                      (:err _) None
              match found
                (:some render)
                  if (fn? render)
                    respo.util.detect/render-node-value $ respo.util.detect/as-render-node $ render on-close
                    <> "|TODO render body"
                (:none) (<> "|TODO render body")
          :schema $ quote $ Fn Options
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/NodeValue
            :generics Options
            :open :decode
        'show-modal! $ %{} 'CodeEntry
          :code $ quote $ defn show-modal! (self d!)
            fn-type $ Fn ModalPluginState
              Fn *dispatch-op (-> R) (:features :io :state)
              -> R
              :generics R
              :features :io :state
              :open :decode
            match self
              (:plugin _node cursor state)
                d! $ hooks/build-states-op ({}) cursor $ modal-updated-state state true
              (:bound _node cursor state bound-states)
                d! $ hooks/build-states-op bound-states cursor $ modal-updated-state state true
          :schema $ quote $ Fn ModalPluginState
            Fn *dispatch-op (-> R) (:features :io :state)
            -> R
            :generics R
            :features :io :state
            :open :decode
        'store-dialog-task! $ %{} 'CodeEntry
          :code $ quote $ defn store-dialog-task! (cursor task) (clear-prompt-task! cursor)
            reset! *dialog-tasks $ &map:assoc @*dialog-tasks cursor task
            , &unit
          :schema $ quote $ Fn (List respo.schema/CoordKey) DialogTask (-> Unit) (:features :state)
        'store-prompt-task! $ %{} 'CodeEntry
          :code $ quote $ defn store-prompt-task! (cursor task) (clear-dialog-task! cursor)
            reset! *prompt-tasks $ &map:assoc @*prompt-tasks cursor task
            , &unit
          :schema $ quote $ Fn (List respo.schema/CoordKey)
            Fn String (-> Unit) (:features :io :state)
            -> Unit
            :features :state
        'style-clear $ %{} 'CodeEntry
          :code $ quote $ defstyle style-clear
            {}
              |& $ {} (:font-size 10) (:cursor :pointer)
                :color $ hsl 270 80 70
                :opacity 0.6
              |&:hover $ {} $ :opacity 1
          :schema $ quote String
        'style-drawer-backdrop $ %{} 'CodeEntry
          :code $ quote $ defstyle style-drawer-backdrop
            {} $ |& $ &merge style/backdrop
              {} $ :padding 0
          :schema $ quote String
        'style-drawer-card $ %{} 'CodeEntry
          :code $ quote $ defstyle style-drawer-card
            {} $ |& $ &merge style/card
              {} (:line-height |32px) (:height |100%) (:max-height |100vh) (:margin-right |0px) (:border-radius |0px) (:max-width |50vw) (:width |24vw) (:min-width |360px) (:box-shadow "|-2px 0px 24px 2px hsla(0,0%,0%,0.2)") (:transition-property |opacity,transform)
          :schema $ quote String
        'style-menu-item $ %{} 'CodeEntry
          :code $ quote $ defstyle style-menu-item
            {}
              |& $ {}
                :border-top $ str "|1px solid " $ hsl 0 0 90
                :padding "|0 16px"
                :cursor :pointer
                :white-space :nowrap
                :line-height |40px
              |&:hover $ {} $ :background-color (hsl 0 0 97)
          :schema $ quote String
        'style-modal-backdrop $ %{} 'CodeEntry
          :code $ quote $ defstyle style-modal-backdrop
            {} $ |& style/backdrop
          :schema $ quote String
        'style-modal-card $ %{} 'CodeEntry
          :code $ quote $ defstyle style-modal-card
            {} $ |& $ &merge style/card
              {} (:line-height |32px) (:box-shadow "|0px 2px 24px 0px hsl(0,0%,0%,0.2)") (:transition-property |opacity,transform)
          :schema $ quote String
        'style-modal-title $ %{} 'CodeEntry
          :code $ quote $ defstyle style-modal-title
            {} $ |& $ {} (:padding |8px)
          :schema $ quote String
        'take-dialog-task! $ %{} 'CodeEntry
          :code $ quote $ defn take-dialog-task! (cursor)
            let
                task $ get @*dialog-tasks cursor
              clear-dialog-task! cursor
              , task
          :schema $ quote $ Fn (List respo.schema/CoordKey)
            -> $ Option DialogTask
            :features :state
        'take-prompt-task! $ %{} 'CodeEntry
          :code $ quote $ defn take-prompt-task! (cursor)
            let
                task $ get @*prompt-tasks cursor
              clear-prompt-task! cursor
              , task
          :schema $ quote $ Fn (List respo.schema/CoordKey)
            -> $ Option $ Fn String (-> Unit) (:features :io :state)
            :features :state
          :tests $ [] $ %{} 'TestEntry (:name |persists-across-renders)
            :code $ quote $ let
                cursor $ [] :prompt-test
                *called $ ref |
                callback $ fn (text)
                  fn-type $ Fn String (-> Unit) (:features :state)
                  reset! *called text
                  , &unit
              store-prompt-task! cursor callback
              (take-prompt-task! cursor) .fold
                fn () &unit
                fn (task)
                  fn-type $ Fn
                    Fn String (-> Unit) (:features :io :state)
                    -> Unit
                  task |hello
              is $ = |hello @*called
              is $
                take-prompt-task! cursor
                , .none?
            :tags $ #{} :regression :unit
        'use-alert $ %{} 'CodeEntry
          :doc "||Alert dialog hook. Shows a simple message box. Returns a plugin object with .show method to display the alert."
          :code $ quote $ defplugin use-alert (states raw-options)
            let
                options $ as-options-map raw-options
                bound-states $ extract-bound-states states
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  match (read-field options :text)
                    (:some text)
                      {} (:show? false) (:text text)
                    (:none)
                      {} $ :show? false
                on-read $ read-on-read raw-options $ fn (_e d!)
                  hooks/dispatch-state! bound-states cursor
                    &map:assoc (as-state-map state) :show? false
                    , d!
                node $ comp-alert-modal
                  match (read-field state :text)
                    (:some text) (&map:assoc options :text text)
                    (:none) (&map:dissoc options :text)
                  modal-visible? state
                  , on-read $ fn (d!)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:alert task) (task d!)
                          _ &unit
                      (:none) &unit
              AlertPluginState :bound node cursor state bound-states
          :examples $ [] $ quote
            let
                alert-plugin $ use-alert (>> states :alert)
                  {} $ :text |demo
              button
                {} $ :on-click $ fn (e d!) (.show alert-plugin d! None)
                <> |Show
          :schema $ quote $ Fn State Options (-> AlertPluginState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-alert-with $ %{} 'CodeEntry
          :doc "||Alert dialog hook. Shows a simple message box. Returns a plugin object with .show method to display the alert."
          :code $ quote $ defn use-alert-with (states raw-options state-op)
            let
                options $ as-options-map raw-options
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  match (read-field options :text)
                    (:some text)
                      {} (:show? false) (:text text)
                    (:none)
                      {} $ :show? false
                on-read $ read-on-read raw-options $ fn (_e d!)
                  d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                node $ comp-alert-modal
                  match (read-field state :text)
                    (:some text) (&map:assoc options :text text)
                    (:none) (&map:dissoc options :text)
                  modal-visible? state
                  , on-read $ fn (d!)
                    d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:alert task) (task d!)
                          _ &unit
                      (:none) &unit
              TypedAlertPluginState :plugin node cursor state state-op
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedAlertPluginState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'use-confirm $ %{} 'CodeEntry
          :doc "|Build a Confirm plugin from Respo states and options. Call (.show plugin dispatch! (fn () ...)) with the ordinary single-Enum dispatcher; the success task is zero-argument. Rendering does not invoke the success task. Closing clears it. The old two-argument cursor/data dispatcher is not supported."
          :code $ quote $ defplugin use-confirm (states raw-options)
            let
                options $ as-options-map raw-options
                bound-states $ extract-bound-states states
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} (:show? false) (:text |)
                node $ comp-confirm-modal
                  if
                    blank? $ read-text state :text |
                    , options $ &map:assoc options :text $ read-text state :text |
                  modal-visible? state
                  fn (_e d!)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task |)
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:confirm task) (task true d!)
                          _ &unit
                      (:none) &unit
                    , &unit
                  dispatch-fn (d!) (clear-prompt-task! cursor)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:confirm task) (task false d!)
                          _ &unit
                      (:none) &unit
                    , &unit
              ConfirmPluginState :bound node cursor state bound-states
          :examples $ []
            quote $ let
                confirm-plugin $ use-confirm (>> states :confirm)
                  {} $ :text "|确认删除？"
              button
                {} $ :on-click $ fn (e d!)
                  .show confirm-plugin d! $ fn () $ println |confirmed
                <> |Delete
            quote $ let
                confirm-plugin $ use-confirm (>> states :confirm)
                  {} $ :text "|Default text"
              button
                {} (:class-name css/button)
                  :on-click $ fn (e d!)
                    .show-with-text confirm-plugin d! "|Confirm with dynamic text?" $ fn () $ println |Confirmed!
                <> "|Show with text"
          :schema $ quote $ Fn State Options (-> ConfirmPluginState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-confirm-with $ %{} 'CodeEntry
          :code $ quote $ defn use-confirm-with (states raw-options state-op)
            let
                options $ as-options-map raw-options
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} (:show? false) (:text |)
                node $ comp-confirm-modal
                  if
                    blank? $ read-text state :text |
                    , options $ &map:assoc options :text $ read-text state :text |
                  modal-visible? state
                  fn (_e d!)
                    d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task |)
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:confirm task) (task true d!)
                          _ &unit
                      (:none) &unit
                    , &unit
                  dispatch-fn (d!) (clear-prompt-task! cursor)
                    d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:confirm task) (task false d!)
                          _ &unit
                      (:none) &unit
                    , &unit
              TypedConfirmPluginState :plugin node cursor state state-op
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedConfirmPluginState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'use-drawer $ %{} 'CodeEntry
          :doc "||Drawer hook. Shows a panel sliding from the side. Use :render function in options to customize content. Supports :style for width and other styles."
          :code $ quote $ defn use-drawer (states options)
            let
                bound-states $ extract-bound-states states
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-drawer options (modal-visible? state)
                  fn (d!)
                    hooks/dispatch-state! bound-states cursor (modal-updated-state state false) d!
              DrawerPluginState :bound node cursor state bound-states
          :examples $ [] $ quote
            let
                drawer-plugin $ use-drawer (>> states :drawer)
                  {} (:title |Settings)
                    :style $ {} $ :width 400
                    :render $ fn (on-close)
                      div ({}) (<> "|Settings content")
              button
                {} $ :on-click $ fn (e d!) (.show drawer-plugin d!)
                <> "|Open Drawer"
          :schema $ quote $ Fn State Options (-> DrawerPluginState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-drawer-with $ %{} 'CodeEntry
          :code $ quote $ defn use-drawer-with (states options state-op)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-drawer options (modal-visible? state)
                  dispatch-fn (d!)
                    d! $ state-op cursor $ modal-updated-state state false
              TypedDrawerState :plugin node cursor state state-op
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedDrawerState
            :generics State Options
            :features :js-ffi
            :open :decode
        'use-modal $ %{} 'CodeEntry
          :doc "||Modal dialog hook. Shows a modal with custom content. Use :render function in options to customize content. Returns a plugin object."
          :code $ quote $ defn use-modal (states options)
            let
                bound-states $ extract-bound-states states
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ modal-node options state $ fn (d!)
                  hooks/dispatch-state! bound-states cursor (modal-updated-state state false) d!
              ModalPluginState :bound node cursor
                decode-map-as state $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
                , bound-states
          :examples $ [] $ quote
            let
                modal-plugin $ use-modal (>> states :modal)
                  {} (:title |Demo)
                    :render $ fn (on-close)
                      div ({}) (<> |Content)
              button
                {} $ :on-click $ fn (e d!) (.show modal-plugin d!)
                <> |Open
          :schema $ quote $ Fn State Options (-> ModalPluginState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-modal-menu $ %{} 'CodeEntry
          :doc "|Modal menu hook. Shows a modal dialog with a list of options defined via `:items` (normalized to `respo-alerts.schema/MenuItem`). Handles selection and title-bar Clear via `:on-result` `(fn (result d!) ...)`, where `result` is `JsNullish respo-alerts.schema/MenuItem` (`MenuItem :item value display` on item click, `nil` on Clear); the menu closes after `:on-result` runs."
          :code $ quote $ defn use-modal-menu (states options)
            let
                bound-states $ extract-bound-states states
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-modal-menu options (modal-visible? state)
                  dispatch-fn (d!)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
                  fn (result d!) (call-modal-menu-result! options result d!)
                    hooks/dispatch-state! bound-states cursor
                      &map:assoc (as-state-map state) :show? false
                      , d!
              ModalMenuPluginState :bound node cursor state bound-states
          :examples $ [] $ quote
            let
                menu-plugin $ use-modal-menu (>> states :menu)
                  {} (:title "|选择")
                    :items $ [] (:: :item |a |A) (:: :item |b |B)
                    :on-result $ fn (result d!)
                      if (js-nullish? result) (println |cleared)
                        match result
                          (:item value display) (println |selected: value display)
                          _ &unit
              button
                {} $ :on-click $ fn (e d!) (.show menu-plugin d!)
                <> |Menu
          :schema $ quote $ Fn State Options (-> ModalMenuPluginState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-modal-menu-with $ %{} 'CodeEntry
          :doc "|Typed `dispatch-op` variant of `use-modal-menu`. Accepts `(cursor state) -> *dispatch-op` as the third argument to construct app-owned state updates. Uses the same `:on-result` contract as `use-modal-menu`: `JsNullish respo-alerts.schema/MenuItem` (`MenuItem :item value display` for normal items, `nil` when clicking the title-bar Clear button)."
          :code $ quote $ defn use-modal-menu-with (states options state-op)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-modal-menu options (modal-visible? state)
                  dispatch-fn (d!)
                    d! $ state-op cursor $ modal-updated-state state false
                  fn (result d!) (call-modal-menu-result! options result d!)
                    d! $ state-op cursor $ modal-updated-state state false
              TypedModalMenuState :plugin node cursor state state-op
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedModalMenuState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'use-modal-with $ %{} 'CodeEntry
          :code $ quote $ defn use-modal-with (states options state-op)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ modal-node options state $ fn (d!)
                  d! $ state-op cursor $ modal-updated-state state false
              TypedModalPluginState :plugin node cursor state state-op
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedModalPluginState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'use-prompt $ %{} 'CodeEntry
          :doc "||Prompt dialog hook. Shows a dialog with text input. Returns a plugin object, call .show with a callback function to receive user input text."
          :code $ quote $ defplugin use-prompt (states raw-options)
            let
                _ $ as-options-map raw-options
                bound-states $ extract-bound-states states
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                initial-override $ match (read-field state :initial)
                  (:some v)
                    Some $ read-text-value v
                  (:none) None
                node $ comp-prompt-modal-initial (>> states :modal) raw-options initial-override (modal-visible? state)
                  fn (text d!)
                    hooks/dispatch-state! bound-states cursor
                      &map:dissoc
                        &map:assoc (as-state-map state) :show? false
                        , :initial
                      , d!
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task text)
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:prompt task) (task text d!)
                          _ &unit
                      (:none) &unit
                  fn (d!) (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                    hooks/dispatch-state! bound-states cursor
                      &map:dissoc
                        &map:assoc (as-state-map state) :show? false
                        , :initial
                      , d!
              PromptPluginNodeCursorState :bound node cursor state bound-states
          :examples $ [] $ quote
            let
                prompt-plugin $ use-prompt (>> states :prompt)
                  {} (:text "|请输入名称") (:placeholder |name)
              button
                {} $ :on-click $ fn (e d!)
                  .show prompt-plugin d! $ fn (text) (println |got: text)
                <> |Input
          :schema $ quote $ Fn State Options (-> PromptPluginNodeCursorState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-prompt-with $ %{} 'CodeEntry
          :code $ quote $ defn use-prompt-with (states raw-options state-op)
            let
                _ $ as-options-map raw-options
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                initial-override $ match (read-field state :initial)
                  (:some v)
                    Some $ read-text-value v
                  (:none) None
                node $ comp-prompt-modal-with-initial (>> states :modal) raw-options initial-override (modal-visible? state)
                  fn (text d!)
                    d! $ state-op cursor $ &map:dissoc (modal-updated-state state false) :initial
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task text)
                    match (take-dialog-task! cursor)
                      (:some dialog-task)
                        match dialog-task
                          (:prompt task) (task text d!)
                          _ &unit
                      (:none) &unit
                  fn (d!) (clear-prompt-task! cursor) (clear-dialog-task! cursor)
                    d! $ state-op cursor $ &map:dissoc (modal-updated-state state false) :initial
                  fn (inner-cursor payload d!)
                    d! $ state-op inner-cursor payload
              TypedPromptPluginState :plugin node cursor state state-op
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedPromptPluginState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'validate-prompt-text $ %{} 'CodeEntry
          :code $ quote $ defn validate-prompt-text (options text)
            let
                found $ match (try-struct->map options)
                  (:some m)
                    match (get m :validator)
                      (:some field-val)
                        match
                          try-decode-map-as field-val $ Option Dynamic
                          (:ok inner-opt) inner-opt
                          (:err _) (Some field-val)
                      (:none) None
                  (:none)
                    match
                      try-decode-map-as options $ Map Dynamic Dynamic
                      (:ok m) (get m :validator)
                      (:err _) None
              match found
                (:some validator)
                  if (fn? validator)
                    prompt-validation-error $ validator text
                    , |
                (:none) |
          :schema $ quote $ Fn Options String (-> String) (:generics Options) (:open :decode)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.core $ :require
          respo.util.format :refer $ hsl
          respo.schema :refer $ DomProps
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp defplugin list-> <> >> div button textarea span input a defeffect dispatch-fn create-list-element
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x space-y
          respo-alerts.config :refer $ dev?
          respo-alerts.style :as style
          respo-alerts.schema :as schema
          calcit.test :refer $ is
          respo-alerts.util :refer $ focus-element! select-element! read-field read-field-or read-field-list merge-optional-styles read-bool data-kind join-classes
          js-ffi.browser :as browser
          respo.hooks :as hooks
    'respo-alerts.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :schema $ quote $ Ref
            typed/State schema/Op $ Map respo.schema/CoordKey schema/StateValue
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when
              and config/dev? $ match op
                (:states ignored-cursor ignored-state) false
                _ true
              shared/console-log! $ str |Dispatch: op
            match op
              (:states cursor value)
                record-op! $ schema/Op :states cursor value
              (:hydrate-storage value)
                record-op! $ schema/Op :hydrate-storage value
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            render-app!
            listen-devtools! |a on-control!
            ; js/window.addEventListener |beforeunload $ fn (event) (persist-storage!)
            ; js/setInterval persist-storage! 60000
            ; let
              (raw (js/localStorage.getItem (:storage-key config/site)))
              when (some? raw)
                dispatch! :hydrate-storage $ parse-cirru-edn raw
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            match (browser/query-selector |.app)
              (:some el) el
              (:none) (raise "|Mount target .app not found")
          :schema $ quote $ Fn (-> browser/DomElementHost) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control)
            reset! *reel $ typed/apply-control updater @*reel control
            render-app!
            , &unit
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            match (get config/site :storage-key)
              (:some k)
                browser/storage-set! k $ format-cirru-edn $ :store @*reel
              (:none) &unit
          :schema $ quote $ Fn (-> Unit) (:features :state)
        'record-op! $ %{} 'CodeEntry
          :code $ quote $ defn record-op! (action)
            reset! *reel $ typed/record-op updater @*reel action (generate-id!) (shared/now-ms)
            render-app!
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ reloaded-reel
                render-app!
                let
                    show-hud! $ js-cast hud! $ Fn String String (-> Unit)
                  show-hud! |ok~ |Ok
              let
                  show-hud-err! $ js-cast hud! $ Fn String JsObject (-> Unit)
                show-hud-err! |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reloaded-reel $ %{} 'CodeEntry
          :code $ quote $ defn reloaded-reel ()
            typed/refresh updater
              assert-type @*reel $ typed/State schema/Op $ Map respo.schema/CoordKey schema/StateValue
              assert-type schema/store $ Map respo.schema/CoordKey schema/StateValue
          :schema $ quote $ Fn
            -> $ typed/State schema/Op $ Map respo.schema/CoordKey schema/StateValue
            :features :state
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with!
              narrow-element $ mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.main $ :require
          respo.core :refer $ render-with! clear-cache! realize-ssr!
          respo.ffi.browser :refer $ narrow-element
          respo-alerts.comp.container :refer $ comp-container
          respo-alerts.updater :refer $ updater
          respo-alerts.schema :as schema
          reel.util :refer $ listen-devtools!
          reel.typed :as typed
          respo-alerts.config :as config
          |./calcit.build-errors :default build-errors
          |bottom-tip :default hud!
          js-ffi.browser :as browser
          js-ffi.shared :as shared
    'respo-alerts.schema $ %{} 'FileEntry
      :defs $ {}
        'AlertOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait AlertOptionOps
            .with-confirm-style $ Fn Self respo-alerts.schema/StyleMap $ -> Self
            .with-on-read $ Fn Self
              Fn (Map Tag respo-alerts.schema/EventDataValue)
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :js-ffi :state
              -> Self
          :schema $ quote Trait
        'AlertOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct AlertOptions (:impls Emptyable DialogTitleOptionOps DialogStyleOptionOps DialogTextOptionOps AlertOptionOps)
            :title $ Option String
            :text $ Option String
            :confirm-text $ Option String
            :card-class $ Option String
            :backdrop-class $ Option String
            :confirm-class $ Option String
            :style $ Option StyleMap
            :card-style $ Option StyleMap
            :backdrop-style $ Option StyleMap
            :confirm-style $ Option StyleMap
            :on-read $ Option $ Fn (Map Tag EventDataValue)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :js-ffi :state
          :schema $ quote StructDef
        'AlertOptions:AlertOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertOptions AlertOptionOps
            .with-confirm-style $ fn (self s)
              assoc self :confirm-style $ Some s
            .with-on-read $ fn (self cb)
              assoc self :on-read $ Some cb
          :schema $ quote Impl
        'AlertOptions:DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertOptions DialogStyleOptionOps
            .with-style $ fn (self s)
              assoc self :style $ Some s
            .with-card-style $ fn (self s)
              assoc self :card-style $ Some s
            .with-backdrop-style $ fn (self s)
              assoc self :backdrop-style $ Some s
            .with-card-class $ fn (self c)
              assoc self :card-class $ Some c
            .with-backdrop-class $ fn (self c)
              assoc self :backdrop-class $ Some c
          :schema $ quote Impl
        'AlertOptions:DialogTextOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertOptions DialogTextOptionOps
            .with-text $ fn (self text)
              assoc self :text $ Some text
            .with-button-text $ fn (self text)
              assoc self :confirm-text $ Some text
            .with-confirm-class $ fn (self c)
              assoc self :confirm-class $ Some c
          :schema $ quote Impl
        'AlertOptions:DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertOptions DialogTitleOptionOps
            .with-title $ fn (self title)
              assoc self :title $ Some title
          :schema $ quote Impl
        'AlertOptions:Emptyable $ %{} 'CodeEntry
          :code $ quote $ defimpl AlertOptions Emptyable
            .empty $ fn (_self) (alert-options)
          :schema $ quote Impl
        'CloseFn $ %{} 'CodeEntry $ :code
          quote $ deftype CloseFn $ Fn Dispatcher (-> Unit) (:features :io :state)
        'ConfirmOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct ConfirmOptions (:impls Emptyable DialogTitleOptionOps DialogStyleOptionOps DialogTextOptionOps)
            :title $ Option String
            :text $ Option String
            :confirm-text $ Option String
            :card-class $ Option String
            :backdrop-class $ Option String
            :confirm-class $ Option String
            :style $ Option StyleMap
            :card-style $ Option StyleMap
            :backdrop-style $ Option StyleMap
          :schema $ quote StructDef
        'ConfirmOptions:DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ConfirmOptions DialogStyleOptionOps
            .with-style $ fn (self s)
              assoc self :style $ Some s
            .with-card-style $ fn (self s)
              assoc self :card-style $ Some s
            .with-backdrop-style $ fn (self s)
              assoc self :backdrop-style $ Some s
            .with-card-class $ fn (self c)
              assoc self :card-class $ Some c
            .with-backdrop-class $ fn (self c)
              assoc self :backdrop-class $ Some c
          :schema $ quote Impl
        'ConfirmOptions:DialogTextOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ConfirmOptions DialogTextOptionOps
            .with-text $ fn (self text)
              assoc self :text $ Some text
            .with-button-text $ fn (self text)
              assoc self :confirm-text $ Some text
            .with-confirm-class $ fn (self c)
              assoc self :confirm-class $ Some c
          :schema $ quote Impl
        'ConfirmOptions:DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ConfirmOptions DialogTitleOptionOps
            .with-title $ fn (self title)
              assoc self :title $ Some title
          :schema $ quote Impl
        'ConfirmOptions:Emptyable $ %{} 'CodeEntry
          :code $ quote $ defimpl ConfirmOptions Emptyable
            .empty $ fn (_self) (confirm-options)
          :schema $ quote Impl
        'DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait DialogStyleOptionOps
            .with-style $ Fn Self respo-alerts.schema/StyleMap $ -> Self
            .with-card-style $ Fn Self respo-alerts.schema/StyleMap $ -> Self
            .with-backdrop-style $ Fn Self respo-alerts.schema/StyleMap $ -> Self
            .with-card-class $ Fn Self String $ -> Self
            .with-backdrop-class $ Fn Self String $ -> Self
          :schema $ quote Trait
        'DialogTextOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait DialogTextOptionOps
            .with-text $ Fn Self String $ -> Self
            .with-button-text $ Fn Self String $ -> Self
            .with-confirm-class $ Fn Self String $ -> Self
          :schema $ quote Trait
        'DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait DialogTitleOptionOps
            .with-title $ Fn Self String $ -> Self
          :schema $ quote Trait
        'Dispatcher $ %{} 'CodeEntry $ :code
          quote $ deftype Dispatcher $ Fn *dispatch-op (-> Unit) (:features :io :state)
        'DrawerOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct DrawerOptions (:impls Emptyable DialogTitleOptionOps DialogStyleOptionOps OverlayRenderOptionOps)
            :title $ Option String
            :card-class $ Option String
            :backdrop-class $ Option String
            :style $ Option StyleMap
            :container-style $ Option StyleMap
            :card-style $ Option StyleMap
            :backdrop-style $ Option StyleMap
            :render $ Option $ Fn
              Fn
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              -> respo.schema/NodeValue
              :features :io :js-ffi :state
          :schema $ quote StructDef
        'DrawerOptions:DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerOptions DialogStyleOptionOps
            .with-style $ fn (self s)
              assoc self :style $ Some s
            .with-card-style $ fn (self s)
              assoc self :card-style $ Some s
            .with-backdrop-style $ fn (self s)
              assoc self :backdrop-style $ Some s
            .with-card-class $ fn (self c)
              assoc self :card-class $ Some c
            .with-backdrop-class $ fn (self c)
              assoc self :backdrop-class $ Some c
          :schema $ quote Impl
        'DrawerOptions:DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerOptions DialogTitleOptionOps
            .with-title $ fn (self title)
              assoc self :title $ Some title
          :schema $ quote Impl
        'DrawerOptions:Emptyable $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerOptions Emptyable
            .empty $ fn (_self) (drawer-options)
          :schema $ quote Impl
        'DrawerOptions:OverlayRenderOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl DrawerOptions OverlayRenderOptionOps
            .with-container-style $ fn (self s)
              assoc self :container-style $ Some s
            .with-render $ fn (self cb)
              assoc self :render $ Some cb
          :schema $ quote Impl
        'EventDataValue $ %{} 'CodeEntry
          :code $ quote $ defunion EventDataValue Bool Number String Tag
          :schema $ quote UnionDef
        'FieldValue $ %{} 'CodeEntry
          :code $ quote $ defunion FieldValue respo.schema/StateValue respo.schema/RespoEvent respo-alerts.schema/MenuItem
          :schema $ quote UnionDef
        'MenuItem $ %{} 'CodeEntry
          :code $ quote $ defenum MenuItem (:item respo.schema/CoordKey MenuItemLabel)
          :schema $ quote EnumDef
        'MenuItemFieldValue $ %{} 'CodeEntry
          :code $ quote $ defunion MenuItemFieldValue respo.schema/CoordKey respo.schema/Element respo.schema/Component
          :schema $ quote UnionDef
        'MenuItemInput $ %{} 'CodeEntry
          :code $ quote $ defunion MenuItemInput MenuItem (Map Tag MenuItemFieldValue)
          :schema $ quote UnionDef
        'MenuItemLabel $ %{} 'CodeEntry
          :code $ quote $ defunion MenuItemLabel String respo.schema/Element respo.schema/Component
          :schema $ quote UnionDef
        'ModalMenuOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait ModalMenuOptionOps
            .with-items $ Fn Self (List respo-alerts.schema/MenuItem) (-> Self)
            .with-on-result $ Fn Self
              Fn (JsNullish respo-alerts.schema/MenuItem)
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :js-ffi :state
              -> Self
          :schema $ quote Trait
        'ModalMenuOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct ModalMenuOptions (:impls Emptyable DialogTitleOptionOps DialogStyleOptionOps ModalMenuOptionOps)
            :title $ Option String
            :card-class $ Option String
            :backdrop-class $ Option String
            :style $ Option StyleMap
            :card-style $ Option StyleMap
            :backdrop-style $ Option StyleMap
            :items $ List MenuItem
            :on-result $ Option $ Fn (JsNullish MenuItem)
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :js-ffi :state
          :schema $ quote StructDef
        'ModalMenuOptions:DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalMenuOptions DialogStyleOptionOps
            .with-style $ fn (self s)
              assoc self :style $ Some s
            .with-card-style $ fn (self s)
              assoc self :card-style $ Some s
            .with-backdrop-style $ fn (self s)
              assoc self :backdrop-style $ Some s
            .with-card-class $ fn (self c)
              assoc self :card-class $ Some c
            .with-backdrop-class $ fn (self c)
              assoc self :backdrop-class $ Some c
          :schema $ quote Impl
        'ModalMenuOptions:DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalMenuOptions DialogTitleOptionOps
            .with-title $ fn (self title)
              assoc self :title $ Some title
          :schema $ quote Impl
        'ModalMenuOptions:Emptyable $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalMenuOptions Emptyable
            .empty $ fn (_self) (modal-menu-options)
          :schema $ quote Impl
        'ModalMenuOptions:ModalMenuOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalMenuOptions ModalMenuOptionOps
            .with-items $ fn (self items) (assoc self :items items)
            .with-on-result $ fn (self cb)
              assoc self :on-result $ Some cb
          :schema $ quote Impl
        'ModalOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct ModalOptions (:impls Emptyable DialogTitleOptionOps DialogStyleOptionOps OverlayRenderOptionOps)
            :title $ Option String
            :card-class $ Option String
            :backdrop-class $ Option String
            :style $ Option StyleMap
            :container-style $ Option StyleMap
            :card-style $ Option StyleMap
            :backdrop-style $ Option StyleMap
            :render $ Option $ Fn
              Fn
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              -> respo.schema/NodeValue
              :features :io :js-ffi :state
          :schema $ quote StructDef
        'ModalOptions:DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalOptions DialogStyleOptionOps
            .with-style $ fn (self s)
              assoc self :style $ Some s
            .with-card-style $ fn (self s)
              assoc self :card-style $ Some s
            .with-backdrop-style $ fn (self s)
              assoc self :backdrop-style $ Some s
            .with-card-class $ fn (self c)
              assoc self :card-class $ Some c
            .with-backdrop-class $ fn (self c)
              assoc self :backdrop-class $ Some c
          :schema $ quote Impl
        'ModalOptions:DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalOptions DialogTitleOptionOps
            .with-title $ fn (self title)
              assoc self :title $ Some title
          :schema $ quote Impl
        'ModalOptions:Emptyable $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalOptions Emptyable
            .empty $ fn (_self) (modal-options)
          :schema $ quote Impl
        'ModalOptions:OverlayRenderOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl ModalOptions OverlayRenderOptionOps
            .with-container-style $ fn (self s)
              assoc self :container-style $ Some s
            .with-render $ fn (self cb)
              assoc self :render $ Some cb
          :schema $ quote Impl
        'Op $ %{} 'CodeEntry
          :doc "|Ops the demo app dispatches. Bound to Respo's :dispatch-op slot, so d! in handlers is checked against it; :states carries component state written by alerts' plugins."
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) respo-alerts.schema/StateValue
            :hydrate-storage $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
          :schema $ quote EnumDef
        'OptionDataValue $ %{} 'CodeEntry
          :code $ quote $ defunion OptionDataValue Bool String Number Tag (Option respo-ui.schema/StyleValue) (List OptionDataValue) (Map respo.schema/CoordKey OptionDataValue)
          :schema $ quote UnionDef
        'OptionValue $ %{} 'CodeEntry
          :code $ quote $ defunion OptionValue respo-alerts.schema/FieldValue
            Fn
              Fn
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              -> respo.schema/NodeValue
          :schema $ quote UnionDef
        'OverlayRenderOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait OverlayRenderOptionOps
            .with-container-style $ Fn Self respo-alerts.schema/StyleMap $ -> Self
            .with-render $ Fn Self
              Fn
                Fn
                  Fn *dispatch-op (-> Unit) (:features :io :state)
                  -> Unit
                  :features :io :state
                -> respo.schema/NodeValue
                :features :io :js-ffi :state
              -> Self
          :schema $ quote Trait
        'PromptOptionOps $ %{} 'CodeEntry
          :code $ quote $ deftrait PromptOptionOps
            .with-placeholder $ Fn Self String $ -> Self
            .with-initial $ Fn Self String $ -> Self
            .with-multiline $ Fn Self Bool $ -> Self
            .with-input-class $ Fn Self String $ -> Self
            .with-input-style $ Fn Self respo-alerts.schema/StyleMap $ -> Self
            .with-validator $ Fn Self
              Fn String (-> String) (:features :io :js-ffi :state)
              -> Self
          :schema $ quote Trait
        'PromptOptions $ %{} 'CodeEntry
          :code $ quote $ defstruct PromptOptions (:impls Emptyable DialogTitleOptionOps DialogStyleOptionOps DialogTextOptionOps PromptOptionOps)
            :title $ Option String
            :text $ Option String
            :placeholder $ Option String
            :initial $ Option String
            :button-text $ Option String
            :multiline? Bool
            :input-class $ Option String
            :card-class $ Option String
            :backdrop-class $ Option String
            :confirm-class $ Option String
            :style $ Option StyleMap
            :input-style $ Option StyleMap
            :card-style $ Option StyleMap
            :backdrop-style $ Option StyleMap
            :validator $ Option $ Fn String (-> String) (:features :io :js-ffi :state)
          :schema $ quote StructDef
        'PromptOptions:DialogStyleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptOptions DialogStyleOptionOps
            .with-style $ fn (self s)
              assoc self :style $ Some s
            .with-card-style $ fn (self s)
              assoc self :card-style $ Some s
            .with-backdrop-style $ fn (self s)
              assoc self :backdrop-style $ Some s
            .with-card-class $ fn (self c)
              assoc self :card-class $ Some c
            .with-backdrop-class $ fn (self c)
              assoc self :backdrop-class $ Some c
          :schema $ quote Impl
        'PromptOptions:DialogTextOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptOptions DialogTextOptionOps
            .with-text $ fn (self text)
              assoc self :text $ Some text
            .with-button-text $ fn (self text)
              assoc self :button-text $ Some text
            .with-confirm-class $ fn (self c)
              assoc self :confirm-class $ Some c
          :schema $ quote Impl
        'PromptOptions:DialogTitleOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptOptions DialogTitleOptionOps
            .with-title $ fn (self title)
              assoc self :title $ Some title
          :schema $ quote Impl
        'PromptOptions:Emptyable $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptOptions Emptyable
            .empty $ fn (_self) (prompt-options)
          :schema $ quote Impl
        'PromptOptions:PromptOptionOps $ %{} 'CodeEntry
          :code $ quote $ defimpl PromptOptions PromptOptionOps
            .with-placeholder $ fn (self text)
              assoc self :placeholder $ Some text
            .with-initial $ fn (self text)
              assoc self :initial $ Some text
            .with-multiline $ fn (self flag) (assoc self :multiline? flag)
            .with-input-class $ fn (self c)
              assoc self :input-class $ Some c
            .with-input-style $ fn (self s)
              assoc self :input-style $ Some s
            .with-validator $ fn (self cb)
              assoc self :validator $ Some cb
          :schema $ quote Impl
        'StateValue $ %{} 'CodeEntry
          :code $ quote $ defunion StateValue Bool String Number Tag (List StateValue) (Map respo.schema/CoordKey StateValue)
          :schema $ quote UnionDef
        'StyleMap $ %{} 'CodeEntry $ :code
          quote $ deftype StyleMap $ Map respo.schema/StyleKey respo-ui.schema/InlineStyleValue
        'alert-options $ %{} 'CodeEntry
          :code $ quote $ defn alert-options ()
            AlertOptions :title None :text None :confirm-text None :card-class None :backdrop-class None :confirm-class None :style None :card-style None :backdrop-style None :confirm-style None :on-read None
          :schema $ quote $ Fn (-> AlertOptions)
        'confirm-button-name $ %{} 'CodeEntry
          :code $ quote $ def confirm-button-name |respo-confirm-button
          :schema $ quote String
        'confirm-options $ %{} 'CodeEntry
          :code $ quote $ defn confirm-options ()
            ConfirmOptions :title None :text None :confirm-text None :card-class None :backdrop-class None :confirm-class None :style None :card-style None :backdrop-style None
          :schema $ quote $ Fn (-> ConfirmOptions)
        'drawer-options $ %{} 'CodeEntry
          :code $ quote $ defn drawer-options ()
            DrawerOptions :title None :card-class None :backdrop-class None :style None :container-style None :card-style None :backdrop-style None :render None
          :schema $ quote $ Fn (-> DrawerOptions)
        'input-box-name $ %{} 'CodeEntry
          :code $ quote $ def input-box-name |respo-prompt-input
          :schema $ quote String
        'modal-menu-options $ %{} 'CodeEntry
          :code $ quote $ defn modal-menu-options ()
            ModalMenuOptions :title None :card-class None :backdrop-class None :style None :card-style None :backdrop-style None :items ([]) :on-result None
          :schema $ quote $ Fn (-> ModalMenuOptions)
        'modal-options $ %{} 'CodeEntry
          :code $ quote $ defn modal-options ()
            ModalOptions :title None :card-class None :backdrop-class None :style None :container-style None :card-style None :backdrop-style None :render None
          :schema $ quote $ Fn (-> ModalOptions)
        'prompt-options $ %{} 'CodeEntry
          :code $ quote $ defn prompt-options ()
            PromptOptions :title None :text None :placeholder None :initial None :button-text None :multiline? false :input-class None :card-class None :backdrop-class None :confirm-class None :style None :input-style None :card-style None :backdrop-style None :validator None
          :schema $ quote $ Fn (-> PromptOptions)
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            {}
              :states $ {}
              :content |
          :schema $ quote $ Map respo.schema/CoordKey StateValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.schema $ :require (respo.schema :as respo-schema) (respo-ui.schema :as respo-ui-schema)
    'respo-alerts.style $ %{} 'FileEntry
      :defs $ {}
        'backdrop $ %{} 'CodeEntry
          :code $ quote $ def backdrop
            {}
              :background-color $ hsl 0 30 10 0.6
              :position :fixed
              :z-index |999
              :padding 16
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'button $ %{} 'CodeEntry
          :code $ quote $ def button
            &merge ui/button $ {} (:border-radius |4px) (:background-color :white)
              :border-color $ hsl 240 60 90
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'card $ %{} 'CodeEntry
          :code $ quote $ def card
            {}
              :background-color $ hsl 0 0 100
              :max-width |600px
              :width |100%
              :max-height |80vh
              :overflow :auto
              :border-radius |3px
              :color $ hsl 0 0 0
              :margin :auto
              :padding 16
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.style $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
    'respo-alerts.trigger $ %{} 'FileEntry
      :defs $ {}
        'comp-trigger $ %{} 'CodeEntry
          :doc "||Trigger component. Wraps an element with visual feedback when active. Uses :trigger-style and :trigger-active-style from options."
          :code $ quote $ defcomp comp-trigger (show? el options)
            div
              {} $ :class-name style-trigger-container
              , el $ div $ {}
                :class-name $ if show?
                  join-classes ([] style-trigger style-trigger-active) ([])
                  , style-trigger
                :style $ merge-optional-styles
                  read-field-or options :trigger-style $ {}
                  if show?
                    read-field-or options :trigger-active-style $ {}
                    {}
          :examples $ [] $ quote
            comp-trigger show?
              button
                {} $ :on-click on-click
                <> "|Click me"
              {}
                :trigger-style $ {} $ :color |blue
                :trigger-active-style $ {} $ :color |red
          :schema $ quote $ Fn Bool respo.schema/Element Options (-> respo.schema/Component) (:generics Options) (:open :decode)
        'style-trigger $ %{} 'CodeEntry
          :code $ quote $ defstyle style-trigger
            {} $ |& $ {} (:border-radius |50%) (:position :absolute) (:transform "|translate(-50%,-50%)") (:top |50%) (:left |50%) (:width 0) (:height 0) (:transition-duration |300ms) (:transition-delay |100ms) (:pointer-events :none) (:z-index |900) (:opacity 1)
              :background $ str "|radial-gradient(" (hsl 0 0 70 0.8) "|0% ," (hsl 0 0 60 0.0) "| 50%)"
          :schema $ quote String
        'style-trigger-active $ %{} 'CodeEntry
          :code $ quote $ defstyle style-trigger-active
            {} $ |& $ {} (:width 2000) (:height 2000) (:opacity 0.3) (:transition-delay |0ms)
          :schema $ quote String
        'style-trigger-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-trigger-container
            {} $ |& $ {} (:display :inline-block) (:position :relative)
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.trigger $ :require
          respo.core :refer $ defcomp defplugin list-> <> >> div button textarea span input a defeffect
          respo-ui.css :as css
          respo.util.format :refer $ hsl
          respo.css :refer $ defstyle
          respo-alerts.util :refer $ read-field read-field-or merge-optional-styles join-classes
    'respo-alerts.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            decode-map-as
              match op
                (:states cursor s)
                  assoc store :states $ decode-map-as
                    respo.cursor/update-state-tree
                      match (get store :states)
                        (:some v) v
                        (:none) ({})
                      , cursor s
                    , respo-alerts.schema/StateValue
                (:hydrate-storage d) d
                _ $ do
                  shared/console-warn! $ str "|Unknown op:" op
                  , store
              Map respo.schema/CoordKey respo-alerts.schema/StateValue
          :schema $ quote $ Fn (Map respo.schema/CoordKey respo-alerts.schema/StateValue) respo-alerts.schema/Op String Number
            -> $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
            :features :js-ffi
          :tests $ [] $ %{} 'TestEntry (:name |typed-demo-state-operations)
            :code $ quote $ let
                restored $ assert-type
                  {}
                    :states $ {}
                    |legacy-field 0
                  Map respo.schema/CoordKey respo-alerts.schema/StateValue
                updated $ updater restored
                  respo-alerts.schema/Op :states ([] :panel |prompt 7)
                    {} $ :open? false
                  , |event 1
              assert= restored $ updater respo-alerts.schema/store (respo-alerts.schema/Op :hydrate-storage restored) |restore 0
              assert= (Some 0) (get updated |legacy-field)
              assert= (Some false)
                respo.cursor/get-state-at updated $ assert-type ([] :states :panel |prompt 7 :data :open?) (List respo.schema/CoordKey)
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.updater $ :require
          respo.cursor :refer $ update-states
          respo-alerts.config :refer $ dev?
          js-ffi.shared :as shared
          respo-alerts.core :refer $ as-state-map
    'respo-alerts.util $ %{} 'FileEntry
      :defs $ {}
        'ReadFieldProbe $ %{} 'CodeEntry
          :doc "|Internal fixture struct for read-field struct test."
          :code $ quote $ defstruct ReadFieldProbe (:value Number)
          :schema $ quote StructDef
          :tags $ #{} :internal
        'data-kind $ %{} 'CodeEntry
          :doc "|Map a calcit.core/Data view to its category tag."
          :code $ quote $ defn data-kind (value)
            cond
                nil? value
                , :nil
              (.ok? (try-decode-map-as value Bool))
                , :bool
              (.ok? (try-decode-map-as value Number))
                , :number
              (.ok? (try-decode-map-as value String))
                , :string
              (.ok? (try-decode-map-as value Tag))
                , :tag
              (.ok? (try-decode-map-as value Symbol))
                , :symbol
              (.ok? (try-decode-map-as value (List Dynamic)))
                , :list
              (.ok? (try-decode-map-as value (Map Dynamic Dynamic)))
                , :map
              (.ok? (try-decode-map-as value (Set Dynamic)))
                , :set
              (fn? value) :fn
              (enum? value) :enum
              (.some? (try-struct->map value))
                , :struct
              (ref? value) :ref
              true :other
          :schema $ quote $ Fn T (-> Tag) (:generics T) (:open :decode)
        'focus-element! $ %{} 'CodeEntry
          :code $ quote $ defn focus-element! (query)
            match (browser/query-selector query)
              (:none) &unit
              (:some target) (browser/element-focus! target)
          :schema $ quote $ Fn String (-> Unit) (:features :js-ffi)
        'join-classes $ %{} 'CodeEntry
          :code $ quote $ defn join-classes (base extra)
            join-string (concat base extra) "| "
          :schema $ quote $ Fn (List String) (List String) (-> String)
        'merge-optional-styles $ %{} 'CodeEntry
          :doc "|Validate optional style containers, preserving nil and right-hand overrides. CSS key/value validation remains owned by Respo."
          :code $ quote $ defn merge-optional-styles (base active)
            let
                read-style-opt $ fn (value)
                  fn-type $ Fn Dynamic
                    -> $ Option schema/StyleMap
                    :open :decode
                  if (nil? value)
                    assert-type None $ Option schema/StyleMap
                    match (try-decode-map-as value schema/StyleMap)
                      (:ok m) (Some m)
                      (:err _) (raise "|Style must be Map or nil")
                checked-base $ read-style-opt base
                checked-active $ read-style-opt active
              match checked-base
                (:none)
                  match checked-active
                    (:none)
                      assert-type nil $ JsNullish schema/StyleMap
                    (:some a)
                      assert-type a $ JsNullish schema/StyleMap
                (:some b)
                  match checked-active
                    (:none)
                      assert-type b $ JsNullish schema/StyleMap
                    (:some a)
                      assert-type (&merge b a) (JsNullish schema/StyleMap)
          :schema $ quote $ Fn B A
            -> $ JsNullish schema/StyleMap
            :generics B A
            :features :js-ffi
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |missing-stays-nil)
              :code $ quote $ assert=
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                merge-optional-styles
                    fn ()
                      fn-type $ Fn
                        -> $ JsNullish Number
                        :features :js-ffi
                      , nil
                  (fn () (fn-type (Fn (-> (JsNullish Number)) (:features :js-ffi))) nil)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |one-sided-and-empty-styles)
              :code $ quote $ let
                  style $ {} $ :color |red
                assert= style $ merge-optional-styles
                    fn ()
                      fn-type $ Fn
                        -> $ JsNullish Number
                        :features :js-ffi
                      , nil
                  , style
                assert= style $ merge-optional-styles style $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                assert= ({})
                  merge-optional-styles ({})
                    (fn () (fn-type (Fn (-> (JsNullish Number)) (:features :js-ffi))) nil)
              :tags $ #{} :unit
            %{} 'TestEntry (:name |active-overrides-base)
              :code $ quote $ assert=
                {} (:color |red) (:display |flex)
                merge-optional-styles
                  {} (:color |blue) (:display |flex)
                  {} $ :color |red
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap "|Style must be Map or nil") (:name |invalid-containers-rejected)
              :code $ quote $ merge-optional-styles 42
                (fn () (fn-type (Fn (-> (JsNullish Number)) (:features :js-ffi))) nil)
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap "|Style must be Map or nil") (:name |rejects-invalid-second-container)
              :code $ quote $ merge-optional-styles
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                , []
              :tags $ #{} :unit
        'read-bool $ %{} 'CodeEntry
          :doc "|Reads an optional Bool field from a Struct or Map, falling back to default-value when missing, nil, or non-Bool."
          :code $ quote $ defn read-bool (value field default-value)
            match (read-field value field)
              (:some v)
                match (try-decode-map-as v 'Bool)
                  (:ok b) b
                  (:err _) default-value
              (:none) default-value
          :schema $ quote $ Fn T Tag Bool (-> Bool) (:generics T) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |reads-bool-fields)
            :code $ quote $ do
              assert= true $ read-bool
                {} $ :show? true
                , :show? false
              assert= false $ read-bool
                {} $ :show? false
                , :show? true
              assert= false $ read-bool ({}) :show? false
              assert= true $ read-bool
                {} $ :show? $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                , :show? true
              assert= false $ read-bool
                {} $ :show? |yes
                , :show? false
            :tags $ #{} :unit
        'read-field $ %{} 'CodeEntry
          :doc "|Reads an optional field from a Struct or Map. A missing field, a nil value, or a value that is neither container reads as None."
          :code $ quote $ defn read-field (value field)
            let
                found $ match (try-struct->map value)
                  (:some m)
                    match (get m field)
                      (:some field-val)
                        match
                          try-decode-map-as field-val $ Option Dynamic
                          (:ok inner-opt) inner-opt
                          (:err _) (Some field-val)
                      (:none) None
                  (:none)
                    match
                      try-decode-map-as value $ Map Dynamic Dynamic
                      (:ok m) (get m field)
                      (:err _) None
              match found
                (:some v)
                  if (nil? v)
                    assert-type None $ Option schema/StateValue
                    match (try-decode-map-as v schema/StateValue)
                      (:ok decoded) (Some decoded)
                      (:err _)
                        assert-type None $ Option schema/StateValue
                (:none)
                  assert-type None $ Option schema/StateValue
          :schema $ quote $ Fn T Tag
            -> $ Option schema/StateValue
            :generics T
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |reads-map)
              :code $ quote $ assert= (Some 1)
                read-field
                  {} $ :value 1
                  , :value
            %{} 'TestEntry (:name |handles-absent-options)
              :code $ quote $ do
                assert= None $ read-field
                    fn ()
                      fn-type $ Fn
                        -> $ JsNullish Number
                        :features :js-ffi
                      , nil
                  , :trigger-style
                assert= None $ read-field
                  {} $ :style $
                    fn ()
                      fn-type $ Fn
                        -> $ JsNullish Number
                        :features :js-ffi
                      , nil
                  , :style
                assert= (Some false)
                  read-field
                    {} $ :show? false
                    , :show?
            %{} 'TestEntry (:name |reads-struct-fields)
              :code $ quote $ let
                  probe $ ReadFieldProbe :value 1
                assert= (Some 1) (read-field probe :value)
                assert= None $ read-field probe :missing
        'read-field-list $ %{} 'CodeEntry
          :doc "|The field as a list of zero or one value, for spreading into `str-spaced`."
          :code $ quote $ defn read-field-list (value field)
            match (read-field value field)
              (:some v)
                match (try-decode-map-as v String)
                  (:ok s) ([] s)
                  (:err _)
                    [] $ to-lispy-string v
              (:none)
                assert-type ([]) (List String)
          :schema $ quote $ Fn T Tag
            -> $ List String
            :generics T
            :open :decode
          :tests $ [] $ %{} 'TestEntry (:name |lists-present-values)
            :code $ quote $ do
              assert= ([] |a)
                read-field-list
                  {} $ :class |a
                  , :class
              assert= ([])
                read-field-list
                  {} $ :class $
                    fn ()
                      fn-type $ Fn
                        -> $ JsNullish Number
                        :features :js-ffi
                      , nil
                  , :class
              assert= |x $ join-classes ([] |x)
                read-field-list ({}) :class
        'read-field-or $ %{} 'CodeEntry
          :doc "|The field, or `fallback` when it is missing or nil."
          :code $ quote $ defn read-field-or (value field fallback)
            match (read-field value field)
              (:some v) v
              (:none) fallback
          :schema $ quote $ Fn T Tag schema/StateValue (-> schema/StateValue) (:generics T) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |falls-back-on-absence)
            :code $ quote $ do
              assert= 0 $ read-field-or ({}) :n 0
              assert= 0 $ read-field-or
                {} $ :n $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                , :n 0
              assert= false $ read-field-or
                {} $ :n false
                , :n 0
        'select-element! $ %{} 'CodeEntry
          :code $ quote $ defn select-element! (query)
            match (browser/query-selector query)
              (:none) &unit
              (:some target)
                browser/element-select! $ browser/selectable-element-host target
          :schema $ quote $ Fn String (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-alerts.util $ :require (js-ffi.browser :as browser) (respo-alerts.schema :as schema)
