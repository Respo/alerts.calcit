
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |respo-alerts
  :entries $ {}
    :default $ {} (:description "|Library entry without dev-only Reel dependency") (:init-fn 'respo-alerts.core/library-smoke!) (:mode :js) (:reload-fn 'respo-alerts.core/library-smoke!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'respo-alerts.schema/Op
    :demo $ {} (:description "|Demo application with Reel devtools") (:init-fn 'respo-alerts.main/main!) (:mode :js) (:reload-fn 'respo-alerts.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/ |js-ffi/
      :type-slots $ {} $ :dispatch-op 'respo-alerts.schema/Op
  :files $ {}
    'respo-alerts.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ read-field-or store :states $ {}
                state $ read-field-or states :data $ {} (:selected |) (:show-modal? false) (:show-modal-menu? false)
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
          :examples $ []
          :schema $ quote $ Fn
            reel.typed/State respo-alerts.schema/Op $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
            Fn reel.typed/Control (-> Unit) (:features :io :js-ffi :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
            :open :decode
        'comp-controlled-modals $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-controlled-modals (states)
            let
                demo-modal $ use-modal (>> states :modal)
                  {} (:title |demo)
                    :style $ {} $ :width 400
                    :container-style $ {}
                    :backdrop-style $ {}
                    :render $ fn (on-close)
                      div ({}) (<> "|Place for child content")
                        button $ {} (:class-name css/button) (:inner-text |Close)
                          :on-click $ fn (e d!) (on-close d!)
                demo-modal-menu $ use-modal-menu (>> states :modal-menu)
                  {} (:title |Demo)
                    :style $ {} $ :width 300
                    :items $ [] (respo-alerts.schema/MenuItem :item |a |A)
                      respo-alerts.schema/MenuItem :item |b $ div ({}) (<> |B)
                    :on-result $ fn (result d!) (println "|got result" result)
                demo-drawer $ use-drawer (>> states :drawer)
                  {} (:title |demo)
                    :style $ {} $ ; :width 400
                    :container-style $ {}
                    :backdrop-style $ {}
                    :render $ fn (on-close)
                      div ({}) (<> "|Place for child content")
                        button $ {} (:class-name css/button) (:inner-text |Close)
                          :on-click $ fn (e d!) (on-close d!)
              div ({})
                div ({}) (<> "|Modal usage")
                div
                  {} $ :style $ {} (:padding "|8px 0px")
                  button $ {} (:inner-text "|show modal") (:class-name css/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show demo-modal d!
                  space-x 8
                  button $ {} (:inner-text "|show modal menu") (:class-name css/button)
                    :on-click $ dispatch-fn (e d!) (.show demo-modal-menu d!)
                  space-x 8
                  button $ {} (:inner-text "|show drawer") (:class-name css/button)
                    :on-click $ dispatch-fn (e d!) (.show demo-drawer d!)
                  .render demo-modal
                  .render demo-modal-menu
                  .render demo-drawer
          :examples $ []
          :schema $ quote $ Fn respo.schema/States (-> respo.schema/Component) (:features :io :js-ffi :state) (:open :decode)
        'comp-demo-trigger $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-demo-trigger (states)
            let
                cursor $ read-field-or states :cursor $ []
                state $ as-state-map $ read-field-or states :data
                  {} $ :visible? false
              div ({})
                div ({}) (<> |Trigger)
                div ({})
                  comp-trigger (read-bool state :visible? false)
                    button $ {} (:inner-text |Toggle) (:class-name css/button)
                      :on-click $ fn (e d!)
                        d! $ respo-alerts.schema/Op :states
                          decode-map-as cursor $ List respo.schema/CoordKey
                          &map:assoc state :visible? $ not $ read-bool state :visible? false
                    {}
          :examples $ []
          :schema $ quote $ Fn respo.schema/States (-> respo.schema/Component) (:open :decode)
        'comp-hooks-usages $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-hooks-usages (states)
            let
                alert-plugin $ use-alert (>> states :alert)
                  {} $ :title |demo
                alert-text-plugin $ use-alert (>> states :alert-text)
                  {} $ :title |demo
                confirm-plugin $ use-confirm (>> states :confirm)
                  {} $ :title |demo
                confirm-prompt-plugin $ use-prompt (>> states :confirm-prompt)
                  {} (:text "|Input confirm text") (:placeholder "|Confirm text")
                    :validator $ fn (text)
                      fn-type $ Fn String $ -> String
                      if (blank? text) "|Please enter text" |
                prompt-plugin $ use-prompt (>> states :prompt)
                  {} $ :title |demo
                prompt-multilines-plugin $ use-prompt (>> states :multilines-prompt)
                  {} (:title "|demo multilines")
                    :text "|This would be a very long content of alerts, like some prompt... write multiple lines:"
                    :initial $ str $ rand_int 100
                    :style $ {}
                    :input-class css/font-code!
                    :multiline? true
                prompt-validation-plugin $ use-prompt (>> states :validation-prompt)
                  {} (:title |validated)
                    :text "|This would be a very long content of alerts, like some prompt... write multiple lines:"
                    :initial $ str $ rand_int 100
                    :style $ {}
                    :input-class css/font-code!
                    :multiline? true
                    :validator validate-cirru-source
              div ({})
                div ({}) (<> |Hooks)
                div ({})
                  comp-trigger (.show? alert-plugin)
                    button $ {} (:inner-text "|show alert") (:class-name css/button)
                      :on-click $ dispatch-fn (e d!) (.show alert-plugin d! None)
                    {}
                  space-x 8
                  button $ {} (:inner-text "|show alert text") (:class-name css/button)
                    :on-click $ dispatch-fn (e d!)
                      .show alert-text-plugin d! $ Some "|DEMO text"
                  space-x 8
                  button $ {} (:inner-text "|show confirm") (:class-name css/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show confirm-plugin d! $ fn () $ println "|after confirmed"
                      , &unit
                  space-x 8
                  button $ {} (:inner-text "|show confirm with text") (:class-name css/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show confirm-prompt-plugin d! $ fn (text)
                        fn-type $ Fn String $ -> Unit
                        .show-with-text confirm-plugin d! (str "|Confirmed: " text)
                          fn () $ println |after-confirmed
                      , &unit
                  space-x 8
                  button $ {} (:inner-text "|show prompt") (:class-name css/button)
                    :on-click $ dispatch-fn (e d!)
                      .show prompt-plugin d! $ fn (text)
                        fn-type $ Fn String $ -> Unit
                        println "|read from prompt" $ to-lispy-string text
                  space-x 8
                  button $ {} (:inner-text "|show multilines prompt") (:class-name css/button)
                    :on-click $ dispatch-fn (e d!)
                      .show prompt-multilines-plugin d! $ fn (text)
                        fn-type $ Fn String $ -> Unit
                        println "|read from prompt" $ to-lispy-string text
                  space-x 8
                  comp-trigger (.show? prompt-validation-plugin)
                    button $ {} (:inner-text "|show validated prompt") (:class-name css/button)
                      :on-click $ dispatch-fn (e d!)
                        .show prompt-validation-plugin d! $ fn (text)
                          fn-type $ Fn String $ -> Unit
                          println "|read from prompt" $ to-lispy-string text
                    {}
                .render alert-plugin
                .render confirm-plugin
                .render confirm-prompt-plugin
                .render prompt-plugin
                .render prompt-multilines-plugin
                .render prompt-validation-plugin
                .render alert-text-plugin
          :examples $ []
          :schema $ quote $ Fn respo.schema/States (-> respo.schema/Component) (:features :io :js-ffi :state) (:open :decode)
        'style-logo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-logo
            {} $ |& $ {} (:width 120)
          :examples $ []
          :schema $ quote String
        'validate-cirru-source $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn validate-cirru-source (source)
            match (try-parse-cirru-list source)
              (:ok forms)
                if (empty? forms) "|Expected at least one Cirru form" |
              (:err error) error
          :examples $ []
          :schema $ quote $ Fn String (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |rejects-empty-and-invalid-parse-results)
            :code $ quote $ do
              assert= | $ validate-cirru-source |a
              assert= false $ blank? $ validate-cirru-source (char-from-code 40)
              assert= false $ blank? $ validate-cirru-source (char-from-code 34)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.comp.container
          :require (respo-ui.core :as ui)
            respo.css :refer $ defstyle
            respo-ui.css :as css
            respo.core :refer $ defcomp >> <> div button textarea span img a dispatch-fn
            respo.comp.space :refer $ space-x space-y
            reel.comp.reel :refer $ comp-typed-reel
            respo-alerts.config :refer $ dev?
            respo-alerts.core :refer $ comp-modal comp-modal-menu use-alert use-confirm use-prompt use-modal use-modal-menu use-drawer as-state-map
            respo.comp.inspect :refer $ comp-inspect
            respo-alerts.style :as style
            |@calcit/std :refer $ rand_int
            respo-alerts.trigger :refer $ comp-trigger
            respo-alerts.util :refer $ read-field read-field-or read-bool join-classes
    'respo-alerts.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/calcit-workflow/) (:title |Alerts) (:icon |http://cdn.tiye.me/logo/respo.png) (:storage-key |respo-alerts)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.config
    'respo-alerts.core $ %{} 'FileEntry
      :defs $ {}
        '%alert-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl AlertPluginState AlertActions
            .render $ fn (self)
              match self $
                :plugin node cursor state
                , node
            .show $ fn (self d! text)
              match self $
                :plugin node cursor state
                match text
                  (:some t)
                    do
                      d! $ make-states-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text t)
                      , &unit
                  (:none)
                    do
                      d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? true
                      , &unit
            .close $ fn (self d!)
              match self $
                :plugin node cursor state
                do
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state
                modal-visible? state
          :examples $ []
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
        '%confirm-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl ConfirmPluginState ConfirmActions
            .render $ fn (self)
              match self $
                :plugin node cursor state
                , node
            .show $ fn (self d! next-task)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn $ -> Unit
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do
                  store-prompt-task! cursor $ as-prompt-task $ fn (ignored)
                    fn-type $ Fn String $ -> Unit
                    next-task
                  d! $ make-states-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text |)
            .show-with-text $ fn (self d! text next-task)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn $ -> Unit
                  -> Unit
                  :features :io :state
              match self $
                :plugin node cursor state
                do
                  store-prompt-task! cursor $ as-prompt-task $ fn (ignored)
                    fn-type $ Fn String $ -> Unit
                    next-task
                  d! $ make-states-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
            .close $ fn (self d!)
              fn-type $ Fn ConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do (clear-prompt-task! cursor)
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
            .show? $ fn (self)
              match self $
                :plugin node cursor state
                modal-visible? state
          :examples $ []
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
        '%drawer-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl DrawerPluginState DrawerActions
            .render $ fn (self)
              match self $
                :plugin node cursor state
                , node
            .show $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? true
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn DrawerPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state
                modal-visible? state
          :examples $ []
          :schema $ quote Impl
        '%modal-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl ModalPluginState ModalActions
            .render $ fn (self)
              match self $
                :plugin node cursor state
                , node
            .show show-modal!
            .close close-modal!
            .show? $ fn (self)
              match self $
                :plugin node cursor state
                modal-visible? state
          :examples $ []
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
        '%modal-menu-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl ModalMenuPluginState ModalMenuActions
            .render $ fn (self)
              match self $
                :plugin node cursor state
                , node
            .show $ fn (self d!)
              fn-type $ Fn ModalMenuPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? true
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn ModalMenuPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state
                modal-visible? state
          :examples $ []
          :schema $ quote Impl
        '%prompt-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl PromptPluginNodeCursorState PromptActions
            .render $ fn (self)
              match self $
                :plugin node cursor state
                , node
            .show $ fn (self d! next-task)
              fn-type $ Fn PromptPluginNodeCursorState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn String (-> R) (:features :io :state)
                -> Unit
                :generics R
                :features :io :state
              match self $
                :plugin node cursor state
                do
                  store-prompt-task! cursor $ as-prompt-task next-task
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? true
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn PromptPluginNodeCursorState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state
                do (clear-prompt-task! cursor)
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state
                modal-visible? state
          :examples $ []
          :schema $ quote Impl
          :tests $ []
            %{} 'TestEntry (:name |stores-callback-across-render)
              :code $ quote $ let
                  cursor $ [] :action-test
                  plugin $ PromptPluginNodeCursorState :plugin
                    respo.schema/Component :name :test :effects ([]) :listeners ([]) :tree None
                    , cursor $ {}
                  next-task $ fn (text) &unit
                  d! $ fn (op) &unit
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
                .show prompt dispatch! $ fn (text) &unit
                .close prompt dispatch!
                .show menu dispatch!
                .close menu dispatch!
                .show drawer dispatch!
                .close drawer dispatch!
                assert= 6 $ .len @calls
              :tags $ #{} :regression :unit
        '%typed-alert-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl TypedAlertPluginState AlertActions
            .render $ fn (self)
              match self $
                :plugin node cursor state state-op
                , node
            .show $ fn (self d! text)
              match self $
                :plugin node cursor state state-op
                match text
                  (:some t)
                    do
                      d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text t)
                      , &unit
                  (:none)
                    do
                      d! $ state-op cursor $ &map:assoc (as-state-map state) :show? true
                      , &unit
            .close $ fn (self d!)
              match self $
                :plugin node cursor state state-op
                do
                  d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state state-op
                modal-visible? state
          :examples $ []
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
        '%typed-confirm-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl TypedConfirmPluginState ConfirmActions
            .render $ fn (self)
              match self $
                :plugin node cursor state state-op
                , node
            .show $ fn (self d! next-task)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn $ -> Unit
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  store-prompt-task! cursor $ as-prompt-task $ fn (ignored)
                    fn-type $ Fn String $ -> Unit
                    next-task
                  d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text |)
            .show-with-text $ fn (self d! text next-task)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                , String
                  Fn $ -> Unit
                  -> Unit
                  :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  store-prompt-task! cursor $ as-prompt-task $ fn (ignored)
                    fn-type $ Fn String $ -> Unit
                    next-task
                  d! $ state-op cursor $ -> (as-state-map state) (&map:assoc :show? true) (&map:assoc :text text)
            .close $ fn (self d!)
              fn-type $ Fn TypedConfirmPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do (clear-prompt-task! cursor)
                  d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
            .show? $ fn (self)
              match self $
                :plugin node cursor state state-op
                modal-visible? state
          :examples $ []
          :schema $ quote Impl
        '%typed-drawer-actions $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote Impl
        '%typed-modal-actions $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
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
        '%typed-modal-menu-actions $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote Impl
        '%typed-prompt-actions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defimpl TypedPromptPluginState PromptActions
            .render $ fn (self)
              match self $
                :plugin node cursor state state-op
                , node
            .show $ fn (self d! next-task)
              fn-type $ Fn TypedPromptPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                Fn String (-> R) (:features :io :state)
                -> Unit
                :generics R
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do
                  store-prompt-task! cursor $ as-prompt-task next-task
                  d! $ state-op cursor $ modal-updated-state state true
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn TypedPromptPluginState
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match self $
                :plugin node cursor state state-op
                do (clear-prompt-task! cursor)
                  d! $ state-op cursor $ modal-updated-state state false
                  , &unit
            .show? $ fn (self)
              match self $
                :plugin node cursor state state-op
                modal-visible? state
          :examples $ []
          :schema $ quote Impl
        '*prompt-tasks $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *prompt-tasks ({})
          :examples $ []
          :schema $ quote $ Ref
            Map (List respo.schema/CoordKey)
              Fn String (-> Unit) (:features :io :state)
        'AlertActions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait AlertActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Option String
              -> Unit
              :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :examples $ []
          :schema $ quote Trait
        'AlertPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum AlertPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :impls AlertActions
          :examples $ []
          :schema $ quote EnumDef
        'ConfirmActions $ %{} 'CodeEntry
          :doc "|Confirm plugin: .show(plugin, dispatch!, next-task) and .show-with-text(plugin, dispatch!, text, next-task). dispatch! receives one Enum operation, including (:: :states cursor data), and returns Unit; next-task receives no arguments and returns Unit. Do not pass the retired (cursor,data) state callback. .close clears the pending task before dispatching closed state."
          :code $ quote $ deftrait ConfirmActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Fn $ -> Unit
              -> Unit
              :features :io :state
            .show-with-text $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              , String
                Fn $ -> Unit
                -> Unit
                :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :examples $ []
          :schema $ quote Trait
        'ConfirmPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ConfirmPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :impls ConfirmActions
          :examples $ []
          :schema $ quote EnumDef
        'DrawerActions $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote Trait
        'DrawerPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum DrawerPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :impls DrawerActions
          :examples $ []
          :schema $ quote EnumDef
        'ModalActions $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote Trait
        'ModalMenuActions $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote Trait
        'ModalMenuPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ModalMenuPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :impls ModalMenuActions
          :examples $ []
          :schema $ quote EnumDef
        'ModalPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ModalPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :impls ModalActions
          :examples $ []
          :schema $ quote EnumDef
        'PluginNodeCursorState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum PluginNodeCursorState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
          :examples $ []
          :schema $ quote EnumDef
        'PromptActions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait PromptActions
            .render $ Fn Self $ -> respo.schema/Component
            .show $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              Fn String (-> R) (:features :io :state)
              -> Unit
              :generics R
              :features :io :state
            .close $ Fn Self
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            .show? $ Fn Self $ -> Bool
          :examples $ []
          :schema $ quote Trait
        'PromptBodyItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion PromptBodyItem respo.schema/Effect respo.schema/Element
          :examples $ []
          :schema $ quote UnionDef
        'PromptEvent $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct PromptEvent (:text String) (:keycode Number) (:meta? Bool) (:ctrl? Bool)
          :examples $ []
          :schema $ quote StructDef
        'PromptKeyAction $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum PromptKeyAction (:submit) (:close) (:ignore)
          :examples $ []
          :schema $ quote EnumDef
        'PromptPluginNodeCursorState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum PromptPluginNodeCursorState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
            :impls PromptActions
          :examples $ []
          :schema $ quote EnumDef
        'TypedAlertPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum TypedAlertPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls AlertActions
          :examples $ []
          :schema $ quote EnumDef
        'TypedConfirmPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum TypedConfirmPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls ConfirmActions
          :examples $ []
          :schema $ quote EnumDef
        'TypedDrawerState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum TypedDrawerState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls DrawerActions
          :examples $ []
          :schema $ quote EnumDef
        'TypedModalMenuState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum TypedModalMenuState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls ModalMenuActions
          :examples $ []
          :schema $ quote EnumDef
        'TypedModalPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum TypedModalPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls ModalActions
          :examples $ []
          :schema $ quote EnumDef
        'TypedPromptPluginState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum TypedPromptPluginState
            :plugin respo.schema/Component (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue)
              Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey respo-alerts.schema/StateValue) (-> *dispatch-op)
            :impls PromptActions
          :examples $ []
          :schema $ quote EnumDef
        'alert-actions-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def alert-actions-plugin AlertPluginState
          :examples $ []
          :schema $ quote EnumDef
        'as-options-map $ %{} 'CodeEntry (:doc "|在选项开放边界校验为 Tag 键 map，nil 视为空。")
          :code $ quote $ defn as-options-map (value)
            if (nil? value)
              assert-type ({}) (Map Tag schema/OptionDataValue)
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
          :examples $ []
          :schema $ quote $ Fn T
            -> $ Map Tag schema/OptionDataValue
            :generics T
            :open :decode
          :tests $ [] $ %{} 'TestEntry (:name |rejects-non-tag-option-key)
            :code $ quote $ assert= true
              try
                do
                  as-options-map $ {} $ |text |hello
                  , false
                fn (message)
                  fn-type $ Fn String $ -> Bool
                  starts-with? message "|respo-alerts expected option keys as tags"
            :tags $ #{} :unit
        'as-prompt-task $ %{} 'CodeEntry (:doc "|把调用方提供的开放回调适配为接收文本的提示任务。")
          :code $ quote $ defn as-prompt-task (f)
            fn (text)
              fn-type $ Fn String (-> Unit) (:features :io :state)
              f text
              , &unit
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn State
            -> $ Map respo.schema/CoordKey schema/StateValue
            :generics State
            :open :decode
        'call-modal-menu-result! $ %{} 'CodeEntry
          :doc "|Invoke the modal menu :on-result callback after verifying it is a function."
          :code $ quote $ defn call-modal-menu-result! (options result d!)
            let
                on-result $ match
                  try-decode-map-as options $ Map Dynamic Dynamic
                  (:ok m)
                    match (get m :on-result)
                      (:some v) v
                      (:none) false
                  (:err _) false
              if (fn? on-result)
                do (on-result result d!) &unit
                raise "|modal menu expects :on-result to be a function"
          :examples $ []
          :schema $ quote $ Fn Options (JsNullish schema/MenuItem)
            Fn *dispatch-op (-> Unit) (:features :io :state)
            -> Unit
            :generics Options
            :features :io :state
            :open :decode
        'clear-prompt-task! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn clear-prompt-task! (cursor)
            reset! *prompt-tasks $ &map:dissoc @*prompt-tasks cursor
            , &unit
          :examples $ []
          :schema $ quote $ Fn (List respo.schema/CoordKey) (-> Unit) (:features :state)
        'close-modal! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn close-modal! (self d!)
            fn-type $ Fn ModalPluginState
              Fn *dispatch-op (-> R) (:features :io :state)
              -> R
              :generics R
              :features :io :state
              :open :decode
            match self $
              :plugin node cursor state
              d! $ make-states-op cursor $ modal-updated-state state false
          :examples $ []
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
                          assert-type
                            {} $ :padding 0
                            Map Tag respo-ui.schema/InlineStyleValue
                          read-style options :style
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
        'comp-esc-listener $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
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
            prompt-modal-body states options show? on-finish! on-close! $ fn (cursor payload d!)
              d! $ make-states-op cursor $ decode-map-as payload respo-alerts.schema/StateValue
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
        'comp-prompt-modal-with $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-prompt-modal-with (states options show? on-finish! on-close! write-state!) (prompt-modal-body states options show? on-finish! on-close! write-state!)
          :examples $ []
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
        'confirm-actions-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def confirm-actions-plugin ConfirmPluginState
          :examples $ []
          :schema $ quote EnumDef
        'drawer-actions-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def drawer-actions-plugin DrawerPluginState
          :examples $ []
          :schema $ quote EnumDef
        'effect-fade $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Fn Bool (-> respo.schema/Effect) (:features :js-ffi)
        'effect-focus $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defeffect effect-focus (query show?) (action el at-place?)
            match action
              :update $ if show? (focus-element! query) &unit
              _ &unit
          :examples $ []
          :schema $ quote $ Fn String Bool (-> respo.schema/Effect) (:features :js-ffi)
        'effect-keydown $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defeffect effect-keydown () (action el at?)
            match action
              :mount $ let
                  listener $ fn (event)
                    fn-type $ Fn browser/EventHost $ -> Unit
                    if
                      =
                        browser/keyboard-event-key $ browser/keyboard-event-host event
                        , |Escape
                      &let
                        _dispatched $ browser/element-dispatch-event! (browser/element-host el) (browser/mouse-event-from-event event)
                        , &unit
                      , &unit
                browser/add-event-listener! |keydown listener
                calcit.js/aset el |_listener listener
                , &unit
              :unmount $ let
                  listener $ browser/event-listener-host $ calcit.js/aget el |_listener
                browser/remove-event-listener! |keydown listener
                calcit.js/js-delete el |_listener
                , &unit
              _ &unit
          :examples $ []
          :schema $ quote $ Fn (-> respo.schema/Effect) (:features :js-ffi)
        'effect-select $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defeffect effect-select (query show?) (action el *local)
            match action
              :update $ if show? (select-element! query) &unit
              _ &unit
          :examples $ []
          :schema $ quote $ Fn String Bool (-> respo.schema/Effect) (:features :js-ffi)
        'effect-slide $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn Event
            -> $ Map Tag schema/EventDataValue
            :generics Event
            :features :js-ffi
            :open :decode
          :tags $ #{} :internal
        'legacy-truthy? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn legacy-truthy? (value)
            if (js-nullish? value) false $ match (try-decode-map-as value Bool)
              (:ok b) b
              (:err _) true
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
          :tests $ [] $ %{} 'TestEntry (:name |runs-without-reel)
            :code $ quote $ assert= &unit (library-smoke!)
            :tags $ #{} :unit
        'make-states-op $ %{} 'CodeEntry
          :doc "|Construct a :states dispatch operation compatible with the host :dispatch-op type slot for default alert plugins. Prefer use-*-with when passing an explicit app Op constructor."
          :code $ quote $ defn make-states-op (cursor payload)
            unsafe-coerce (respo-alerts.schema/Op :states cursor payload) *dispatch-op
          :examples $ []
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
          :examples $ []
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
            %{} 'TestEntry (:name |missing-and-invalid-containers-rejected)
              :code $ quote $ let
                  check-invalid! $ fn (value)
                    fn-type $ Fn T (-> Unit) (:generics T) (:open :decode)
                    assert= true $ try
                      do (menu-items value) false
                      fn (message)
                        fn-type $ Fn String $ -> Bool
                        = message "|Menu items must be List"
                check-invalid! $
                  fn ()
                    fn-type $ Fn
                      -> $ JsNullish Number
                      :features :js-ffi
                    , nil
                check-invalid! 42
                check-invalid! true
                check-invalid! :item
                check-invalid! |item
                check-invalid! $ {}
              :tags $ #{} :unit
        'modal-actions-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def modal-actions-plugin ModalPluginState
          :examples $ []
          :schema $ quote EnumDef
        'modal-menu-actions-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def modal-menu-actions-plugin ModalMenuPluginState
          :examples $ []
          :schema $ quote EnumDef
        'modal-node $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn modal-node (options state on-close)
            comp-modal options (modal-visible? state) on-close
          :examples $ []
          :schema $ quote $ Fn Options State
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/Component
            :generics Options State
            :features :js-ffi
        'modal-updated-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn modal-updated-state (state show?)
            &map:assoc (as-state-map state) :show? show?
          :examples $ []
          :schema $ quote $ Fn T Bool
            -> $ Map respo.schema/CoordKey schema/StateValue
            :generics T
            :open :decode
        'modal-visible? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn modal-visible? (state) (read-bool state :show? false)
          :examples $ []
          :schema $ quote $ Fn T (-> Bool) (:generics T)
        'prompt-actions-plugin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def prompt-actions-plugin PromptPluginNodeCursorState
          :examples $ []
          :schema $ quote EnumDef
        'prompt-event-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prompt-event-text (event)
            let
                event-info $ read-prompt-event event
              :text event-info
          :examples $ []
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
        'prompt-key-action $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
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
        'prompt-modal-body $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prompt-modal-body (states options show? on-finish! on-close! write-state!)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data ({})
                initial $ read-text options :initial |
                text $ read-text state :text initial
                check-submit! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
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
                            props $ DomProps :value (Some text) :on-input
                              Some $ fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn *dispatch-op (-> Unit) (:features :io :state)
                                  -> Unit
                                write-state! cursor
                                  &map:assoc (as-state-map state) :text $ :text $ read-dom-prompt-event e
                                  , d!
                              , :on-keydown
                                Some $ fn (e d!)
                                  fn-type $ Fn respo.schema/RespoEvent
                                    Fn *dispatch-op (-> Unit) (:features :io :state)
                                    -> Unit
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
                                , :placeholder $ match (read-field options :placeholder)
                                  (:some placeholder)
                                    js-nullish->option $ prompt-placeholder placeholder
                                  (:none) None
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
                                check-submit! d!
                            <> $ read-text options :button-text |Finish
                      comp-esc-listener show? $ fn (d!)
                        fn-type $ Fn
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                        on-close! d!
                        write-state! cursor ({}) d!
                    []
          :examples $ []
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
        'prompt-placeholder $ %{} 'CodeEntry
          :doc "|Validate the optional String placeholder before constructing DOM props."
          :code $ quote $ defn prompt-placeholder (value)
            if (nil? value) nil $ match (try-decode-map-as value String)
              (:ok s) s
              (:err _) (raise "|Prompt placeholder must be String or nil")
          :examples $ []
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
            %{} 'TestEntry (:name |invalid-values-rejected)
              :code $ quote $ let
                  check-invalid! $ fn (value)
                    fn-type $ Fn T (-> Unit) (:generics T) (:open :decode)
                    assert= true $ try
                      do (prompt-placeholder value) false
                      fn (message)
                        fn-type $ Fn String $ -> Bool
                        , true
                check-invalid! 42
                check-invalid! true
                check-invalid! :Example
                check-invalid! $ {}
                check-invalid! $ []
              :tags $ #{} :unit
        'prompt-validation-error $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn prompt-validation-error (value)
            match (try-decode-map-as value 'String)
              (:ok s) s
              (:err _) |
          :examples $ []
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
          :examples $ []
          :schema $ quote $ Fn respo.schema/RespoEvent (-> PromptEvent) (:features :js-ffi) (:open :decode)
        'read-menu-items $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-menu-items (options)
            let
                raw-items $ match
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
          :examples $ []
          :schema $ quote $ Fn Options
            -> $ List schema/MenuItem
            :generics Options
            :open :decode
        'read-on-read $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-on-read (options default-fn)
            let
                found $ match
                  try-decode-map-as options $ Map Dynamic Dynamic
                  (:ok m) (get m :on-read)
                  (:err _) None
              match found
                (:some cb)
                  if (fn? cb)
                    fn (e d!) (cb e d!) &unit
                    , default-fn
                (:none) default-fn
          :examples $ []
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
        'read-prompt-event $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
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
        'read-state-cursor $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-state-cursor (states)
            decode-map-as
              read-field-or states :cursor $ []
              List respo.schema/CoordKey
          :examples $ []
          :schema $ quote $ Fn T
            -> $ List respo.schema/CoordKey
            :generics T
            :open :decode
        'read-style $ %{} 'CodeEntry
          :doc "|读取样式选项，nil 视为空 Map。沿原 guard 校验 Tag 键，每个值受检解码为 respo-ui.schema/InlineStyleValue（标量或 Option）；单属性 nil 应改为 Option :none。"
          :code $ quote $ defn read-style (options k)
            let
                found $ match (try-struct->map options)
                  (:some m) (get m k)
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
          :examples $ []
          :schema $ quote $ Fn T Tag
            -> $ Map Tag respo-ui.schema/InlineStyleValue
            :generics T
            :open :decode
          :tests $ [] $ %{} 'TestEntry (:name |checked-inline-style-values)
            :code $ quote $ let
                style $ {} (:color |red) (:padding 8) (:display :flex)
                  :opacity $ Some 0.5
                  :transform None
              assert= style $ read-style
                {} $ :style style
                , :style
              assert= ({})
                read-style ({}) :style
              assert= true $ try
                do
                  read-style
                    {} $ :style $ {} (:color true)
                    , :style
                  , false
                fn (message)
                  fn-type $ Fn String $ -> Bool
                  , true
              assert= true $ try
                do
                  read-style
                    {} $ :style $ {} (:color |red)
                      :transform $
                        fn ()
                          fn-type $ Fn
                            -> $ JsNullish Number
                            :features :js-ffi
                          , nil
                    , :style
                  , false
                fn (message)
                  fn-type $ Fn String $ -> Bool
                  , true
            :tags $ #{} :unit
        'read-text $ %{} 'CodeEntry (:doc "|读取文本选项并校验为字符串，nil 时使用默认文本。")
          :code $ quote $ defn read-text (options k default-text)
            let
                v $ read-field-or options k default-text
              match (try-decode-map-as v String)
                (:ok s) s
                (:err _)
                  raise $ str "|respo-alerts expected text at " k "|, got: " $ data-kind v
          :examples $ []
          :schema $ quote $ Fn T Tag String (-> String) (:generics T) (:open :decode)
        'read-text-value $ %{} 'CodeEntry (:doc "|把可选的显示值转成文本，nil 为空字符串。")
          :code $ quote $ defn read-text-value (value)
            if (nil? value) | $ match (try-decode-map-as value String)
              (:ok s) s
              (:err _) (str value)
          :examples $ []
          :schema $ quote $ Fn T (-> String) (:generics T) (:open :decode)
        'render-modal-body $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-modal-body (options on-close)
            let
                found $ match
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
          :examples $ []
          :schema $ quote $ Fn Options
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
            -> respo.schema/NodeValue
            :generics Options
            :open :decode
        'show-modal! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn show-modal! (self d!)
            fn-type $ Fn ModalPluginState
              Fn *dispatch-op (-> R) (:features :io :state)
              -> R
              :generics R
              :features :io :state
              :open :decode
            match self $
              :plugin node cursor state
              d! $ make-states-op cursor $ modal-updated-state state true
          :examples $ []
          :schema $ quote $ Fn ModalPluginState
            Fn *dispatch-op (-> R) (:features :io :state)
            -> R
            :generics R
            :features :io :state
            :open :decode
        'store-prompt-task! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn store-prompt-task! (cursor task)
            reset! *prompt-tasks $ &map:assoc @*prompt-tasks cursor task
            , &unit
          :examples $ []
          :schema $ quote $ Fn (List respo.schema/CoordKey)
            Fn String (-> Unit) (:features :io :state)
            -> Unit
            :features :state
        'style-clear $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-clear
            {}
              |& $ {} (:font-size 10) (:cursor :pointer)
                :color $ hsl 270 80 70
                :opacity 0.6
              |&:hover $ {} $ :opacity 1
          :examples $ []
          :schema $ quote String
        'style-drawer-backdrop $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-drawer-backdrop
            {} $ |& $ &merge style/backdrop
              {} $ :padding 0
          :examples $ []
          :schema $ quote String
        'style-drawer-card $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-drawer-card
            {} $ |& $ &merge style/card
              {} (:line-height |32px) (:height |100%) (:max-height |100vh) (:margin-right |0px) (:border-radius |0px) (:max-width |50vw) (:width |24vw) (:min-width |360px) (:box-shadow "|-2px 0px 24px 2px hsla(0,0%,0%,0.2)") (:transition-property |opacity,transform)
          :examples $ []
          :schema $ quote String
        'style-menu-item $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-menu-item
            {}
              |& $ {}
                :border-top $ str "|1px solid " $ hsl 0 0 90
                :padding "|0 16px"
                :cursor :pointer
                :white-space :nowrap
                :line-height |40px
              |&:hover $ {} $ :background-color (hsl 0 0 97)
          :examples $ []
          :schema $ quote String
        'style-modal-backdrop $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-modal-backdrop
            {} $ |& style/backdrop
          :examples $ []
          :schema $ quote String
        'style-modal-card $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-modal-card
            {} $ |& $ &merge style/card
              {} (:line-height |32px) (:box-shadow "|0px 2px 24px 0px hsl(0,0%,0%,0.2)") (:transition-property |opacity,transform)
          :examples $ []
          :schema $ quote String
        'style-modal-title $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-modal-title
            {} $ |& $ {} (:padding |8px)
          :examples $ []
          :schema $ quote String
        'take-prompt-task! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn take-prompt-task! (cursor)
            let
                task $ get @*prompt-tasks cursor
              clear-prompt-task! cursor
              , task
          :examples $ []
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
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  match (read-field options :text)
                    (:some text)
                      {} (:show? false) (:text text)
                    (:none)
                      {} $ :show? false
                on-read $ read-on-read raw-options $ fn (e d!)
                  d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                node $ comp-alert-modal
                  match (read-field state :text)
                    (:some text) (&map:assoc options :text text)
                    (:none) (&map:dissoc options :text)
                  modal-visible? state
                  , on-read $ fn (d!)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
              AlertPluginState :plugin node cursor state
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
                on-read $ read-on-read raw-options $ fn (e d!)
                  d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                node $ comp-alert-modal
                  match (read-field state :text)
                    (:some text) (&map:assoc options :text text)
                    (:none) (&map:dissoc options :text)
                  modal-visible? state
                  , on-read $ fn (d!)
                    d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
              TypedAlertPluginState :plugin node cursor state state-op
          :examples $ []
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedAlertPluginState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'use-confirm $ %{} 'CodeEntry
          :doc "|Build a Confirm plugin from Respo states and options. Call (.show plugin dispatch! (fn () ...)) with the ordinary single-Enum dispatcher; the success task is zero-argument. Rendering does not invoke the success task. Closing clears it. The old two-argument cursor/data dispatcher is not supported."
          :code $ quote $ defplugin use-confirm (states options)
            let
                options $ as-options-map options
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} (:show? false) (:text |)
                node $ comp-confirm-modal
                  if
                    blank? $ read-text state :text |
                    , options $ &map:assoc options :text $ read-text state :text |
                  modal-visible? state
                  fn (e d!)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task |)
                    , &unit
                  dispatch-fn (d!) (clear-prompt-task! cursor)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                    , &unit
              ConfirmPluginState :plugin node cursor state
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
        'use-confirm-with $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-confirm-with (states options state-op)
            let
                options $ as-options-map options
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} (:show? false) (:text |)
                node $ comp-confirm-modal
                  if
                    blank? $ read-text state :text |
                    , options $ &map:assoc options :text $ read-text state :text |
                  modal-visible? state
                  fn (e d!)
                    d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task |)
                    , &unit
                  dispatch-fn (d!) (clear-prompt-task! cursor)
                    d! $ state-op cursor $ &map:assoc (as-state-map state) :show? false
                    , &unit
              TypedConfirmPluginState :plugin node cursor state state-op
          :examples $ []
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
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-drawer options (modal-visible? state)
                  fn (d!)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
              DrawerPluginState :plugin node cursor state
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
        'use-drawer-with $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-drawer-with (states options state-op)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-drawer options (modal-visible? state)
                  dispatch-fn (d!)
                    d! $ state-op cursor $ modal-updated-state state false
              TypedDrawerState :plugin node cursor state state-op
          :examples $ []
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
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ modal-node options state $ fn (d!)
                  d! $ make-states-op cursor $ modal-updated-state state false
              ModalPluginState :plugin node cursor $ decode-map-as state $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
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
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-modal-menu options (modal-visible? state)
                  dispatch-fn (d!)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                  fn (result d!) (call-modal-menu-result! options result d!)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
              ModalMenuPluginState :plugin node cursor state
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
          :examples $ []
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedModalMenuState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'use-modal-with $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-modal-with (states options state-op)
            let
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ modal-node options state $ fn (d!)
                  d! $ state-op cursor $ modal-updated-state state false
              TypedModalPluginState :plugin node cursor state state-op
          :examples $ []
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
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-prompt-modal (>> states :modal) raw-options (modal-visible? state)
                  fn (text d!)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task text)
                  fn (d!) (clear-prompt-task! cursor)
                    d! $ make-states-op cursor $ &map:assoc (as-state-map state) :show? false
              PromptPluginNodeCursorState :plugin node cursor state
          :examples $ [] $ quote
            let
                prompt-plugin $ use-prompt (>> states :prompt)
                  {} (:text "|请输入名称") (:placeholder |name)
              button
                {} $ :on-click $ fn (e d!)
                  .show prompt-plugin d! $ fn (text) (println |got: text)
                <> |Input
          :schema $ quote $ Fn State Options (-> PromptPluginNodeCursorState) (:generics State Options) (:features :io :js-ffi :state) (:open :decode)
        'use-prompt-with $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn use-prompt-with (states raw-options state-op)
            let
                _ $ as-options-map raw-options
                cursor $ read-state-cursor states
                state $ as-state-map $ read-field-or states :data
                  {} $ :show? false
                node $ comp-prompt-modal-with (>> states :modal) raw-options (modal-visible? state)
                  fn (text d!)
                    d! $ state-op cursor $ modal-updated-state state false
                    (take-prompt-task! cursor) .fold
                      fn () &unit
                      fn (task) (task text)
                  fn (d!) (clear-prompt-task! cursor)
                    d! $ state-op cursor $ modal-updated-state state false
                  fn (cursor payload d!)
                    d! $ state-op cursor payload
              TypedPromptPluginState :plugin node cursor state state-op
          :examples $ []
          :schema $ quote $ Fn State Options
            Fn (List respo.schema/CoordKey) (Map respo.schema/CoordKey schema/StateValue) (-> *dispatch-op)
            -> TypedPromptPluginState
            :generics State Options
            :features :io :js-ffi :state
            :open :decode
        'validate-prompt-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn validate-prompt-text (options text)
            let
                found $ match
                  try-decode-map-as options $ Map Dynamic Dynamic
                  (:ok m) (get m :validator)
                  (:err _) None
              match found
                (:some validator)
                  if (fn? validator)
                    prompt-validation-error $ validator text
                    , |
                (:none) |
          :examples $ []
          :schema $ quote $ Fn Options String (-> String) (:generics Options) (:open :decode)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.core
          :require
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
    'respo-alerts.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :examples $ []
          :schema $ quote $ Ref
            typed/State schema/Op $ Map respo.schema/CoordKey schema/StateValue
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            if (enum? op)
              do
                when
                  and config/dev? $ match op
                    (:states ignored-cursor ignored-state) false
                    _ true
                  shared/console-log! $ str |Dispatch: op
                match op
                  (:states cursor value)
                    record-op! $ schema/Op :states
                      decode-map-as cursor $ List respo.schema/CoordKey
                      decode-map-as value respo-alerts.schema/StateValue
                  (:hydrate-storage value)
                    record-op! $ schema/Op :hydrate-storage $ match
                      try-decode-map-as value $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
                      (:ok m) m
                      (:err _) (raise "|hydrated store must be a Map")
                  _ $ shared/console-warn! $ str "|Unknown op:" op
                , &unit
              raise "|alert renderer operation must be an Enum"
          :examples $ []
          :schema $ quote $ Fn Input (-> Unit) (:generics Input) (:features :io :js-ffi :state) (:open :decode)
        'main! $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            (browser/query-selector |.app) .unwrap
          :examples $ []
          :schema $ quote $ Fn (-> browser/DomElementHost) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control)
            reset! *reel $ typed/apply-control updater @*reel control
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :js-ffi :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            browser/storage-set!
                get config/site :storage-key
                , .unwrap
              format-cirru-edn $ :store @*reel
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :state)
        'record-op! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn record-op! (action)
            reset! *reel $ typed/record-op updater @*reel action (generate-id!) (shared/now-ms)
            render-app!
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reloaded-reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reloaded-reel ()
            typed/refresh updater
              assert-type @*reel $ typed/State schema/Op $ Map respo.schema/CoordKey schema/StateValue
              assert-type schema/store $ Map respo.schema/CoordKey schema/StateValue
          :examples $ []
          :schema $ quote $ Fn
            -> $ typed/State schema/Op $ Map respo.schema/CoordKey schema/StateValue
            :features :state
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with!
              narrow-element $ mount-target
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.main
          :require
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
        'EventDataValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion EventDataValue Bool Number String Tag
          :examples $ []
        'FieldValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion FieldValue respo.schema/StateValue respo.schema/RespoEvent respo-alerts.schema/MenuItem
          :examples $ []
        'MenuItem $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum MenuItem (:item respo.schema/CoordKey MenuItemLabel)
          :examples $ []
          :schema $ quote EnumDef
        'MenuItemFieldValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion MenuItemFieldValue respo.schema/CoordKey respo.schema/Element respo.schema/Component
          :examples $ []
        'MenuItemInput $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion MenuItemInput MenuItem (Map Tag MenuItemFieldValue)
          :examples $ []
        'MenuItemLabel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion MenuItemLabel String respo.schema/Element respo.schema/Component
          :examples $ []
        'Op $ %{} 'CodeEntry
          :doc "|Ops the demo app dispatches. Bound to Respo's :dispatch-op slot, so d! in handlers is checked against it; :states carries component state written by alerts' plugins."
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) respo-alerts.schema/StateValue
            :hydrate-storage $ Map respo.schema/CoordKey respo-alerts.schema/StateValue
          :examples $ []
          :schema $ quote EnumDef
        'OptionDataValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion OptionDataValue Bool String Number Tag (Option respo-ui.schema/StyleValue) (List OptionDataValue) (Map respo.schema/CoordKey OptionDataValue)
          :examples $ []
        'OptionValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion OptionValue respo-alerts.schema/FieldValue
            Fn
              Fn
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              -> respo.schema/NodeValue
          :examples $ []
        'StateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StateValue Bool String Number Tag (List StateValue) (Map respo.schema/CoordKey StateValue)
          :examples $ []
        'StyleMap $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftype StyleMap (Map respo.schema/StyleKey respo-ui.schema/InlineStyleValue)
          :examples $ []
        'confirm-button-name $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def confirm-button-name |respo-confirm-button
          :examples $ []
          :schema $ quote String
        'input-box-name $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def input-box-name |respo-prompt-input
          :examples $ []
          :schema $ quote String
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            {}
              :states $ {}
              :content |
          :examples $ []
          :schema $ quote $ Map respo.schema/CoordKey StateValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.schema
          :require (respo.schema :as respo-schema) (respo-ui.schema :as respo-ui-schema)
    'respo-alerts.style $ %{} 'FileEntry
      :defs $ {}
        'backdrop $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def backdrop
            {}
              :background-color $ hsl 0 30 10 0.6
              :position :fixed
              :z-index |999
              :padding 16
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'button $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def button
            &merge ui/button $ {} (:border-radius |4px) (:background-color :white)
              :border-color $ hsl 240 60 90
          :examples $ []
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'card $ %{} 'CodeEntry (:doc |)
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
          :examples $ []
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.style
          :require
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
        'style-trigger $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-trigger
            {} $ |& $ {} (:border-radius |50%) (:position :absolute) (:transform "|translate(-50%,-50%)") (:top |50%) (:left |50%) (:width 0) (:height 0) (:transition-duration |300ms) (:transition-delay |100ms) (:pointer-events :none) (:z-index |900) (:opacity 1)
              :background $ str "|radial-gradient(" (hsl 0 0 70 0.8) "|0% ," (hsl 0 0 60 0.0) "| 50%)"
          :examples $ []
          :schema $ quote String
        'style-trigger-active $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-trigger-active
            {} $ |& $ {} (:width 2000) (:height 2000) (:opacity 0.3) (:transition-delay |0ms)
          :examples $ []
          :schema $ quote String
        'style-trigger-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-trigger-container
            {} $ |& $ {} (:display :inline-block) (:position :relative)
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.trigger
          :require
            respo.core :refer $ defcomp defplugin list-> <> >> div button textarea span input a defeffect
            respo-ui.css :as css
            respo.util.format :refer $ hsl
            respo.css :refer $ defstyle
            respo-alerts.util :refer $ read-field read-field-or merge-optional-styles join-classes
    'respo-alerts.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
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
          :examples $ []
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
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.updater
          :require
            respo.cursor :refer $ update-states
            respo-alerts.config :refer $ dev?
            js-ffi.shared :as shared
            respo-alerts.core :refer $ as-state-map
    'respo-alerts.util $ %{} 'FileEntry
      :defs $ {}
        'ReadFieldProbe $ %{} 'CodeEntry
          :doc "|Internal fixture struct for read-field struct test."
          :code $ quote $ defstruct ReadFieldProbe (:value Number)
          :examples $ []
          :schema $ quote StructDef
          :tags $ #{} :internal
        'data-kind $ %{} 'CodeEntry
          :doc "|Map a calcit.core/Data view to its category tag."
          :code $ quote $ defn data-kind (value)
            cond
                nil? value
                , :nil
              (bool? value) :bool
              (number? value) :number
              (string? value) :string
              (tag? value) :tag
              (symbol? value) :symbol
              (list? value) :list
              (map? value) :map
              (set? value) :set
              (fn? value) :fn
              (enum? value) :enum
              (.some? (try-struct->map value))
                , :struct
              (ref? value) :ref
              true :other
          :examples $ []
          :schema $ quote $ Fn T (-> Tag) (:generics T) (:open :decode)
        'focus-element! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn focus-element! (query)
            match (browser/query-selector query)
              (:none) &unit
              (:some target) (browser/element-focus! target)
          :examples $ []
          :schema $ quote $ Fn String (-> Unit) (:features :js-ffi)
        'join-classes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn join-classes (base extra)
            join-string (concat base extra) "| "
          :examples $ []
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
          :examples $ []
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
            %{} 'TestEntry (:name |invalid-containers-rejected)
              :code $ quote $ let
                  check-invalid! $ fn (value)
                    fn-type $ Fn T (-> Unit) (:generics T) (:open :decode)
                    assert= true $ try
                      do
                        merge-optional-styles value $
                          fn ()
                            fn-type $ Fn
                              -> $ JsNullish Number
                              :features :js-ffi
                            , nil
                        , false
                      fn (message)
                        fn-type $ Fn String $ -> Bool
                        = message "|Style must be Map or nil"
                    assert= true $ try
                      do
                        merge-optional-styles
                            fn ()
                              fn-type $ Fn
                                -> $ JsNullish Number
                                :features :js-ffi
                              , nil
                          , value
                        , false
                      fn (message)
                        fn-type $ Fn String $ -> Bool
                        = message "|Style must be Map or nil"
                check-invalid! 42
                check-invalid! true
                check-invalid! :style
                check-invalid! |red
                check-invalid! $ []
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
          :examples $ []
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
                  (:some m) (get m field)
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
          :examples $ []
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
          :examples $ []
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
          :examples $ []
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
        'select-element! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn select-element! (query)
            match (browser/query-selector query)
              (:none) &unit
              (:some target)
                browser/element-select! $ browser/selectable-element-host target
          :examples $ []
          :schema $ quote $ Fn String (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns respo-alerts.util
          :require (js-ffi.browser :as browser) (respo-alerts.schema :as schema)
