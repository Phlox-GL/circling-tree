
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |phlox/ |touch-control/
      :type-slots $ {}
  :files $ {}
    'app.comp.bezier-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-bezier-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-bezier-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :points $ [] ([] 40 100) ([] 200 100) ([] 200 400) ([] 40 400)
                  :n 80
                points $ ->
                  phlox.util/prop-list-or state :points $ []
                  map $ fn (p)
                    .unwrap-or (phlox.util/val->numbers p) ([] 0 0)
              container ({})
                path-graphics ([] 0 0)
                  let[] (p1 p2 q1 q2) points $ let
                      n $ app.util/state-number state :n
                    gen-trail p1 p2 q1 q2 n
                create-list :container ({})
                  map-indexed points $ fn (idx point)
                    phlox.core/child-pair idx $ comp-drag-point (app.util/child-states states idx)
                      {} (:position point)
                        :on-change $ fn (value d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          match (phlox.util/val->numbers value)
                            (:some pt)
                              d! cursor $ assoc state :points $ assoc points idx pt
                            (:none) &unit
                comp-slider (app.util/child-states states :n)
                  {} (:title |n)
                    :position $ [] 0 -40
                    :value $ app.util/state-number state :n
                    :unit 0.3
                    :round? true
                    :on-change $ fn (value d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match (phlox.util/val->number value)
                        (:some num)
                          d! cursor $ assoc state :n $ &max 1 (round num)
                        (:none) &unit
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'gen-trail $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn gen-trail (p1 p2 q1 q2 n)
            let
                p-unit $ divide-x (subtract-path p2 p1) n
                q-unit $ divide-x (subtract-path q1 q2) n
              ->
                range $ inc n
                mapcat $ fn (idx)
                  hint-fn $ Fn Number $ -> (List PathOp)
                  let
                      p3 $ add-path p1 $ multiply-path p-unit ([] idx 0)
                      q3 $ add-path q2 $ multiply-path q-unit ([] idx 0)
                      m-unit $ divide-x (subtract-path q3 p3) n
                      mp $ add-path p3 $ multiply-path m-unit ([] idx 0)
                    [] (PathOp :move-to p3)
                      PathOp :line-style (hslx 200 100 70) 3 0.3
                      PathOp :line-to mp
                      PathOp :line-style (hslx 20 100 70) 3 0.9
                      PathOp :line-to q3
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number) (List Number) (List Number) Number
            -> $ List PathOp
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.bezier-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point add-path subtract-path divide-x multiply-path
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
    'app.comp.chars-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-char $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-char (touch-key kind)
            container ({})
              rect $ {}
                :position $ [] -3 -3
                :size $ [] 46 46
                :line-style $ {}
                  :color $ hslx 0 0 100
                  :alpha 0.4
                  :width 1
              create-list :container ({})
                -> (range 4)
                  mapcat $ fn (y)
                    hint-fn $ Fn Number $ ->
                      List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxChild
                    -> (range 4)
                      map $ fn (x)
                        phlox.core/child-pair (str x |+ y)
                          container
                            {} $ :position $ [] (* x 10) (* y 10)
                            comp-stroke touch-key kind
          :examples $ []
          :schema $ quote $ Fn Nil Number (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'comp-chars-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-chars-demo (touch-key)
            container ({})
              create-list :container
                {} $ :position $ [] 0 0
                -> (range 10)
                  mapcat $ fn (y)
                    hint-fn $ Fn Number $ ->
                      List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxChild
                    -> (range 10)
                      map $ fn (x)
                        phlox.core/child-pair (str x |+ y)
                          container
                            {} $ :position $ [] (* x 54) (* y 54)
                            comp-char touch-key $ decode-map-as (rand-int 6) 'Number
              comp-reset $ [] -140 40
          :examples $ []
          :schema $ quote $ Fn Nil (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-stroke $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-stroke (touch-key kind)
            let
                empty-ops $ assert-type ([]) (List PathOp)
              path-graphics ([] 0 0)
                concat-ops
                  [] $ PathOp :line-style (hslx 0 0 100) 1 1
                  match kind
                    0 $ concat-ops (rand-stroke straight-strokes) (rand-stroke straight-strokes)
                    1 $ concat-ops (rand-stroke slash-strokes) (rand-stroke slash-strokes)
                    2 $ rand-stroke $ []
                      concat-ops (rand-stroke straight-strokes) (rand-stroke straight-strokes)
                      concat-ops (rand-stroke slash-strokes) (rand-stroke slash-strokes)
                      rand-stroke dot-strokes
                      , empty-ops
                    3 $ rand-stroke $ [] (rand-stroke curve-strokes) (rand-stroke dot-strokes) empty-ops
                    4 $ rand-stroke $ []
                      concat-ops (rand-stroke straight-strokes) (rand-stroke straight-strokes)
                      concat-ops (rand-stroke curve-strokes) (rand-stroke curve-strokes)
                      rand-stroke dot-strokes
                      , empty-ops
                    5 $ rand-stroke $ []
                      concat-ops (rand-stroke slash-strokes) (rand-stroke slash-strokes)
                      rand-stroke curve-strokes
                      , empty-ops
                    _ $ rand-stroke $ []
                      concat-ops (rand-stroke straight-strokes) (rand-stroke straight-strokes)
                      rand-stroke curve-strokes
                      , empty-ops
          :examples $ []
          :schema $ quote $ Fn Nil Number (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'concat-ops $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn concat-ops (a b) (concat a b)
          :examples $ []
          :schema $ quote $ Fn (List T) (List T)
            -> $ List T
            :generics T
        'curve-strokes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def curve-strokes
            []
              []
                PathOp :move-to $ [] 0 0
                PathOp :arc ([] 0 10) 10 $ [] (* -0.5 phlox.math/ffi-pi) 0
              []
                PathOp :move-to $ [] 10 0
                PathOp :arc ([] 0 0) 10 $ [] 0 $ * 0.5 phlox.math/ffi-pi
              []
                PathOp :move-to $ [] 10 10
                PathOp :arc ([] 10 0) 10 $ [] (* 0.5 phlox.math/ffi-pi) phlox.math/ffi-pi
              []
                PathOp :move-to $ [] 0 10
                PathOp :arc ([] 10 10) 10 $ [] phlox.math/ffi-pi $ * 1.5 phlox.math/ffi-pi
          :examples $ []
          :schema $ quote $ List (List PathOp)
        'dot-strokes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dot-strokes
            []
              []
                PathOp :move-to $ [] 4 5
                PathOp :arc ([] 5 5) 1 $ [] (- 0 phlox.math/ffi-pi) phlox.math/ffi-pi
                PathOp :close-path
              []
                PathOp :move-to $ [] 0 5
                PathOp :arc ([] 5 5) 4 $ [] (- 0 phlox.math/ffi-pi) phlox.math/ffi-pi
                PathOp :close-path
          :examples $ []
          :schema $ quote $ List (List PathOp)
        'rand-stroke $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-stroke (strokes)
            .unwrap $ nth strokes $ decode-map-as
              rand-int $ .len strokes
              , 'Number
          :examples $ []
          :schema $ quote $ Fn (List T) (-> T) (:generics T) (:features :js-ffi)
        'slash-strokes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def slash-strokes
            []
              []
                PathOp :move-to $ [] 0 0
                PathOp :line-to $ [] 10 10
              []
                PathOp :move-to $ [] 10 0
                PathOp :line-to $ [] 0 10
              []
          :examples $ []
          :schema $ quote $ List (List PathOp)
        'straight-strokes $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def straight-strokes
            []
              []
                PathOp :move-to $ [] 5 0
                PathOp :line-to $ [] 5 10
              []
                PathOp :move-to $ [] 0 5
                PathOp :line-to $ [] 10 5
              []
          :examples $ []
          :schema $ quote $ List (List PathOp)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.chars-demo
          :require
            phlox.core :refer $ defcomp hslx rect circle text container create-list path-graphics
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point rand-nth rand rand-int
            app.style :as style
            phlox.schema :refer $ PathOp
    'app.comp.chord-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-chord-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-chord-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:size 20)
              container ({})
                phlox.core/path-graphics ([] 200 320)
                  generate-ops $ app.util/state-number state :size
                comp-slider (>> states :size)
                  {}
                    :value $ app.util/state-number state :size
                    :title |Size
                    :unit 0.1
                    :round? true
                    :on-change $ fn (n d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match (phlox.util/val->number n)
                        (:some num)
                          d! cursor $ assoc state :size $ &min 300
                            &max (round num) 4
                        (:none) &unit
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'generate-ops $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn generate-ops (size)
            let
                r 320
                shares $ + 2 size
              -> (range shares) shuffle $ mapcat $ fn (idx)
                hint-fn $ Fn Number $ -> (List phlox.schema/PathOp)
                let
                    t $ * 2 phlox.math/ffi-pi idx $ / 1 shares
                    t2 $ decode-map-as
                      rand $ * 2 phlox.math/ffi-pi
                      , 'Number
                    color $ hslx
                      * 180 t $ / 1 phlox.math/ffi-pi
                      , 100 60
                  []
                    phlox.schema/PathOp :move-to $ []
                      * r $ phlox.core/ffi-cos t
                      * r $ phlox.core/ffi-sin t
                    phlox.schema/PathOp :line-style color 2 0.8
                    phlox.schema/PathOp :quadratic-to ([] 0 0)
                      []
                        * r $ phlox.core/ffi-cos t2
                        * r $ phlox.core/ffi-sin t2
                    phlox.schema/PathOp :line-style color 0 0
                    phlox.schema/PathOp :directed-arc ([] 0 0) r ([] t2 t)
                      <
                        phlox.core/ffi-abs $ - t t2
                        , phlox.math/ffi-pi
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ List phlox.schema/PathOp
            :features :js-ffi
        'shuffle $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn shuffle (xs) (js/console.warn "|TODO shuffle" xs) xs
          :examples $ []
          :schema $ quote $ Fn (List A)
            -> $ List A
            :generics A
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.chord-demo
          :require
            phlox.core :refer $ defcomp >> hslx g rect circle text container graphics create-list
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point rand-color rand rand-int
            phlox.comp.slider :refer $ comp-slider
    'app.comp.circle-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-circle-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-circle-demo (touch-key)
            container
              {} $ :position $ [] 0 140
              comp-reset $ [] -80 -100
              create-list :container ({})
                -> (range 60)
                  map $ fn (idx)
                    phlox.core/child-pair idx $ path-graphics ([] 300 0) (generate-circle-ops idx)
          :examples $ []
          :schema $ quote $ Fn Nil (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'generate-circle-ops $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn generate-circle-ops (idx)
            loop
                angle 0
                acc $ assert-type ([]) (List PathOp)
              if
                > angle $ + phlox.math/ffi-pi -0.3 $ decode-map-as (rand 1.4) 'Number
                , acc $ let
                    ratio $ / 1 $ inc idx
                    a1 $ + angle $ * 0.4 ratio
                    a2 $ + a1 $ * 6 ratio (phlox.core/ffi-random)
                    r0 $ / 180 phlox.math/ffi-pi
                  recur
                    + a2 $ * 0.2 ratio
                    conj acc
                      PathOp :line-style
                        * (phlox.core/ffi-random) (hslx 0 0 100)
                        , 6 0
                      PathOp :directed-arc ([] 0 0) (* 8 idx)
                        [] (* r0 angle) (* r0 a1)
                        , false
                      PathOp :line-style
                        * (phlox.core/ffi-random) (hslx 0 0 100)
                        , 4 1
                      PathOp :directed-arc ([] 0 0) (* 8 idx)
                        [] (* r0 a1) (* r0 a2)
                        , false
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ List PathOp
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.circle-demo
          :require
            phlox.core :refer $ defcomp hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand rand-int
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'cap-name $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn cap-name (x)
            match (get x 0)
              (:none) x
              (:some initial)
                str
                  decode-map-as (js/String.prototype.toUpperCase.call initial) 'String
                  slice x 1
          :examples $ []
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                tab $ :tab store
                states $ :states store
                touch-key nil
              container
                {} $ :position $ [] -250 -320
                create-list :container
                  {} $ :position $ [] 40 40
                  -> tabs $ map-indexed $ fn (idx item)
                    phlox.core/child-pair idx $ comp-tab
                      cap-name $ to-string item
                      , item idx $ = tab (Some item)
                container
                  {} $ :position $ [] 280 80
                  match (.unwrap-or tab :sun)
                    :sun $ comp-sun-demo touch-key
                    :circle $ comp-circle-demo touch-key
                    :tree $ comp-tree-demo $ >> states :tree
                    :walking $ comp-walking-demo touch-key
                    :grow $ comp-grow-demo touch-key
                    :rotate $ comp-rotate-demo $ >> states :rotate
                    :rects $ comp-rects-demo touch-key
                    :chars $ comp-chars-demo touch-key
                    :bezier $ comp-bezier-demo $ >> states :bezier
                    :cycloid $ comp-cycloid-demo $ >> states :cycloid
                    :chord $ comp-chord-demo $ >> states :chord
                    :oscillo $ comp-oscillo-demo $ >> states :oscillo
                    :geocentric $ comp-geocentric-demo $ >> states :geocentric
                    :snowflake $ comp-snowflake-demo $ >> states :snowflake
                    :harmono $ comp-harmono-demo $ >> states :harmono
                    :satellite $ comp-satellite-demo $ >> states :satellite
                    _ $ text $ {}
                      :text $ str "|Unknown " $ .unwrap-or tab :sun
                      :style $ {} $ :fill (hslx 0 0 100)
                      :position $ [] 0 0
                circle $ {}
                  :position $ [] 80 560
                  :fill $ hslx 200 90 30
                  :alpha 1
                  :radius 10
                  :on $ {} $ :pointertap
                    fn (e d!) (app.util/ffi-request-fullscreen)
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-tab $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-tab (title tab idx selected?)
            container
              {} $ :position $ [] 0 (* 32 idx)
              rect $ {}
                :position $ [] 0 0
                :size $ [] 80 28
                :fill $ hslx 200 60 $ if selected? 30 14
                :on $ {} $ :pointertap
                  fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! :tab tab
              text $ {} (:text title)
                :position $ [] 8 3
                :style $ {}
                  :fill $ hslx 0 0 100
                  :font-size 20
                  :font-family style/font-fancy
          :examples $ []
          :schema $ quote $ Fn String Tag Number Bool (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'tabs $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def tabs
            [] :sun :circle :rects :walking :grow :chars :cycloid :chord :oscillo :geocentric :rotate :bezier :tree :snowflake :harmono :satellite
          :examples $ []
          :schema $ quote $ List Tag
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container graphics create-list
            app.comp.sun-demo :refer $ comp-sun-demo
            app.comp.circle-demo :refer $ comp-circle-demo
            app.comp.tree-demo :refer $ comp-tree-demo
            app.comp.walking-demo :refer $ comp-walking-demo
            app.comp.grow-demo :refer $ comp-grow-demo
            app.comp.rotate-demo :refer $ comp-rotate-demo
            app.comp.rects-demo :refer $ comp-rects-demo
            app.comp.chars-demo :refer $ comp-chars-demo
            app.comp.bezier-demo :refer $ comp-bezier-demo
            app.comp.cycloid-demo :refer $ comp-cycloid-demo
            app.comp.chord-demo :refer $ comp-chord-demo
            app.comp.oscillo-demo :refer $ comp-oscillo-demo
            app.comp.geocentric-demo :refer $ comp-geocentric-demo
            app.comp.snowflake-demo :refer $ comp-snowflake-demo
            app.comp.harmono-demo :refer $ comp-harmono-demo
            app.comp.satellite-demo :refer $ comp-satellite-demo
            app.style :as style
            clojure.string :as string
    'app.comp.cycloid-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-cycloid-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-cycloid-demo (states)
            let
                state $ phlox.util/prop-map-or states :data $ {} (:r1 312) (:r2 80) (:r3 96) (:r4 20) (:r5 8) (:steps 2000) (:v 0.11) (:round? true)
              container ({}) (comp-numbers-control state states)
                path-graphics ([] 400 400)
                  let
                      r1 $ app.util/state-number state :r1
                      r2 $ app.util/state-number state :r2
                      r3 $ app.util/state-number state :r3
                      r4 $ app.util/state-number state :r4
                      r5 $ app.util/state-number state :r5
                      trail $ ->
                        range $ app.util/state-number state :steps
                        map $ fn (idx)
                          let
                              t $ * idx $ app.util/state-number state :v
                              dr $ - r1 r2
                              dr2 $ - r2 r3
                              dr3 $ - r3 r4
                              dr4 $ - r4 r5
                              t2 $ negate $ / (* t r1) r2
                              t3 $ negate $ / (* t2 r2) r3
                              t4 $ negate $ / (* t3 r3) r4
                              t5 $ negate $ / (* t4 r4) r5
                            -> (polar-point dr t)
                              add-path $ if (zero? r2) ([] 0 0) (polar-point dr2 t2)
                              add-path $ if (zero? r3) ([] 0 0) (polar-point dr3 t3)
                              add-path $ if (zero? r4) ([] 0 0) (polar-point dr4 t4)
                              add-path $ if (zero? r5) ([] 0 0) (polar-point r5 t5)
                    concat
                      []
                        PathOp :line-style (hslx 0 80 70) 2 0.7
                        PathOp :move-to $ .unwrap-or (first trail) ([] 0 0)
                      -> trail rest $ map $ fn (p) (PathOp :line-to p)
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-numbers-control $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-numbers-control (state states)
            let
                cursor $ phlox.util/prop-cursor states
                params $ [] :r1 :r2 :r3 :r4 :r5 :steps :v
                is-round? $ phlox.util/prop-bool-or state :round? false
                rand-value $ fn () $ if is-round?
                  -
                    decode-map-as (rand-int 300) (quote Number)
                    , 100
                  -
                    decode-map-as (rand 300) (quote Number)
                    , 100
              container
                {} $ :position $ [] -40 -80
                create-list :container ({})
                  -> params $ map-indexed $ fn (idx param)
                    phlox.core/child-pair idx $ comp-slider (app.util/child-states states idx)
                      {}
                        :value $ app.util/state-number state param
                        :position $ [] (* idx 130) 30
                        :unit $ get-unit param
                        :round? $ if is-round? (get-round? param) false
                        :title $ to-string param
                        :on-change $ fn (v d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          match (phlox.util/val->number v)
                            (:some num)
                              d! cursor $ assoc state param $ round-value num param
                            (:none) &unit
                comp-switch $ {} (:value is-round?) (:title "|Round value?")
                  :position $ [] 0 100
                  :on-change $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ assoc state :round? $ not is-round?
                comp-button $ {} (:text |rand2)
                  :position $ [] 100 80
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ merge state $ {}
                      :r1 $ rand-value
                      :r2 $ rand-value
                      :r3 0
                      :r4 0
                      :r5 0
                comp-button $ {} (:text |rand3)
                  :position $ [] 240 80
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ merge state $ {}
                      :r1 $ rand-value
                      :r2 $ rand-value
                      :r3 $ rand-value
                      :r4 0
                      :r5 0
                comp-button $ {} (:text |rand4)
                  :position $ [] 380 80
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ merge state $ {}
                      :r1 $ rand-value
                      :r2 $ rand-value
                      :r3 $ rand-value
                      :r4 $ rand-value
                      :r5 0
                comp-button $ {} (:text |rand5)
                  :position $ [] 520 80
                  :on-pointertap $ fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ merge state $ {}
                      :r1 $ rand-value
                      :r2 $ rand-value
                      :r3 $ rand-value
                      :r4 $ rand-value
                      :r5 $ rand-value
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'get-round? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-round? (param)
            contains? (#{} :r1 :r2 :r3 :r4 :r5 :steps) param
          :examples $ []
          :schema $ quote $ Fn Tag (-> Bool)
        'get-unit $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-unit (param)
            match param (:r1 0.2) (:r2 0.1) (:r3 0.04) (:r4 0.04) (:r5 0.04) (:steps 20) (:v 0.001) (_ 1)
          :examples $ []
          :schema $ quote $ Fn Tag (-> Number)
        'polar-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn polar-point (r theta)
            []
              * r $ phlox.core/ffi-cos theta
              * r $ phlox.core/ffi-sin theta
          :examples $ []
          :schema $ quote $ Fn Number Number
            -> $ List Number
            :features :js-ffi
        'round-value $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn round-value (v param)
            match param
              :steps $ decode-map-as
                js/Math.max 0 $ js/Math.round v
                , 'Number
              _ v
          :examples $ []
          :schema $ quote $ Fn Number Tag (-> Number) (:features :js-ffi)
        'zero? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn zero? (x) (= x 0)
          :examples $ []
          :schema $ quote $ Fn Number (-> Bool)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.cycloid-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point add-path subtract-path multiply-path rand rand-int
            phlox.comp.button :refer $ comp-button
            phlox.comp.slider :refer $ comp-slider
            phlox.comp.switch :refer $ comp-switch
    'app.comp.geocentric-demo $ %{} 'FileEntry
      :defs $ {}
        'InitialStateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion InitialStateValue Number Tag
          :examples $ []
          :schema $ quote UnionDef
        'comp-geocentric-control $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-geocentric-control (state states)
            container
              {} $ :position $ [] 0 -20
              create-list :container ({})
                -> ([] :r2 :v2 :r3 :v3 :steps :step)
                  map-indexed $ fn (idx param)
                    phlox.core/child-pair idx $ comp-slider (>> states param)
                      {}
                        :title $ to-string param
                        :position $ [] (* idx 140) 0
                        :value $ app.util/state-number state param
                        :unit $ match param (:step 0.001) (:steps 10) (_ 1)
                        :on-change $ fn (value d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          match (phlox.util/val->number value)
                            (:some num)
                              d! (phlox.util/prop-cursor states)
                                assoc state param $ match param
                                  :r2 $ &max 1 $ round num
                                  :v2 $ &max 1 $ round num
                                  :r3 $ &max 1 $ round num
                                  :v3 $ &max 1 $ round num
                                  :steps $ round num
                                  _ num
                            (:none) &unit
              comp-button $ {} (:text |Random)
                :position $ [] 580 40
                :on-pointertap $ fn (e d!)
                  hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                  d! (phlox.util/prop-cursor states)
                    {}
                      :r2 $ decode-map-as (rand-int 200) (quote Number)
                      :v2 $ decode-map-as (rand 3) (quote Number)
                      :r3 $ decode-map-as (rand-int 200) (quote Number)
                      :v3 $ decode-map-as (rand 3) (quote Number)
                      :steps 4000
                      :step 0.1
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-geocentric-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-geocentric-demo (states)
            let
                state $ phlox.util/prop-map-or states :data initial-state
              container ({})
                path-graphics ([] 400 360)
                  let
                      steps $ app.util/state-number state :steps
                      step $ app.util/state-number state :step
                      r2 $ app.util/state-number state :r2
                      r3 $ app.util/state-number state :r3
                      trail $ -> (range steps)
                        map $ fn (idx)
                          let
                              t $ * idx step
                            add-path
                              add-path
                                []
                                  * 200 $ phlox.core/ffi-cos t
                                  * 200 $ phlox.core/ffi-sin t
                                []
                                  * r2 $ phlox.core/ffi-cos $ * t (app.util/state-number state :v2)
                                  * r2 $ phlox.core/ffi-sin $ * t (app.util/state-number state :v2)
                              []
                                * r3 $ phlox.core/ffi-cos $ * t (app.util/state-number state :v3)
                                * r3 $ phlox.core/ffi-sin $ * t (app.util/state-number state :v3)
                    concat
                      []
                        phlox.schema/PathOp :move-to $ .unwrap-or (first trail) ([] 0 0)
                        phlox.schema/PathOp :line-style (hslx 0 80 80) 2 1
                      -> trail rest $ map $ fn (point) (phlox.schema/PathOp :line-to point)
                comp-geocentric-control state states
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'get-unit $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-unit (param)
            match param (:r2 1) (:r3 0.5) (:v2 0.2) (:v3 0.2) (:steps 100) (:step 0.001) (_ 1)
          :examples $ []
          :schema $ quote $ Fn Tag (-> Number)
        'initial-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def initial-state
            {} (:r2 100) (:r3 16) (:v2 30) (:v3 260) (:steps 2000) (:step 0.002) (:selected :r2)
          :examples $ []
          :schema $ quote $ Map Tag InitialStateValue
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.geocentric-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            app.util :refer $ rand-point rand-color add-path rand rand-int
            phlox.comp.button :refer $ comp-button
            phlox.comp.slider :refer $ comp-slider
    'app.comp.grow-demo $ %{} 'FileEntry
      :defs $ {}
        '*grid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *grid ({})
          :examples $ []
          :schema $ quote $ Ref
            Map (List Number) Bool
        'TrailPiece $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct TrailPiece (:key String)
            :from $ List Number
            :to $ List Number
          :examples $ []
          :schema $ quote StructDef
        'TrailPoint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct TrailPoint (:key String)
            :position $ List Number
          :examples $ []
          :schema $ quote StructDef
        'TrailStep $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct TrailStep
            :points $ List app.comp.grow-demo/TrailPoint
            :pieces $ List app.comp.grow-demo/TrailPiece
          :examples $ []
          :schema $ quote StructDef
        'comp-grow-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-grow-demo (touch-key)
            let
                trails $ generate-trails
              container ({})
                create-list :container
                  {} $ :position $ [] 700 400
                  -> trails $ map-indexed $ fn (idx trail)
                    phlox.core/child-pair idx $ path-graphics ([] 0 0) (get-trail-ops trail)
                comp-reset $ [] 0 0
          :examples $ []
          :schema $ quote $ Fn Nil (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'expand-directions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn expand-directions (base)
            []
              add-path base $ [] 0 -1
              add-path base $ [] 0 1
              add-path base $ [] 1 0
              add-path base $ [] -1 0
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ List $ List Number
        'generate-trails $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn generate-trails ()
            reset! *grid $ {}
            let
                trails $ -> (range 12)
                  map $ fn (x) (rand-point 140 60)
                  distinct
              &doseq (point trails) (swap! *grid assoc point true)
              loop
                  idx 50
                  points-with-keys $ map trails $ fn (point)
                    hint-fn $ Fn (List Number) (-> TrailPoint)
                    TrailPoint :key
                      decode-map-as (shortid/generate) 'String
                      , :position point
                  acc $ assert-type ([]) (List TrailPiece)
                if (= 0 idx) (group-trail-pieces acc)
                  let
                      result $ iterate-trails points-with-keys
                    recur (dec idx) (:points result)
                      concat acc $ :pieces result
          :examples $ []
          :schema $ quote $ Fn
            -> $ List $ List
              List $ List Number
            :features :js-ffi :state
        'get-trail-ops $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-trail-ops (trail)
            let
                zoom-in $ [] 6 0
              concat
                [] $ phlox.schema/PathOp :line-style
                  hslx
                    decode-map-as (rand 360) 'Number
                    + 20 $ decode-map-as (rand-int 80) 'Number
                    + 20 $ decode-map-as (rand-int 80) 'Number
                  , 2 1
                -> trail rest $ mapcat $ fn (stop)
                  hint-fn $ Fn
                    List $ List Number
                    -> $ List phlox.schema/PathOp
                  []
                    phlox.schema/PathOp :move-to $ multiply-path
                      .unwrap-or (first stop) ([] 0 0)
                      , zoom-in
                    phlox.schema/PathOp :line-to $ multiply-path
                      .unwrap-or (last stop) ([] 0 0)
                      , zoom-in
          :examples $ []
          :schema $ quote $ Fn
            List $ List $ List Number
            -> $ List phlox.schema/PathOp
            :features :js-ffi
        'group-trail-pieces $ %{} 'CodeEntry
          :doc "|groups pieces by their trail key, kept outside `loop` so the decode types stay in a function body"
          :code $ quote $ defn group-trail-pieces (pieces)
            -> pieces
              group-by $ fn (piece)
                hint-fn $ Fn TrailPiece $ -> String
                :key piece
              .map-list $ fn (pair)
                hint-fn $ Fn
                  Tuple String $ List TrailPiece
                  -> $ List $ List (List Number)
                let[] (_ trail) pair $ map trail $ fn (piece)
                  hint-fn $ Fn TrailPiece $ ->
                    List $ List Number
                  [] (:from piece) (:to piece)
          :examples $ []
          :schema $ quote $ Fn (List TrailPiece)
            -> $ List $ List
              List $ List Number
        'iterate-trails $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn iterate-trails (points)
            let
                result $ foldl points
                  TrailStep :points ([]) :pieces $ []
                  fn (step point)
                    hint-fn $ Fn TrailStep TrailPoint $ -> TrailStep
                    let
                        k $ :key point
                        base $ :position point
                        directions $ expand-directions base
                        available $ -> directions
                          filter-not $ fn (x)
                            hint-fn $ Fn (List Number) (-> Bool)
                            .unwrap-or (get @*grid x) false
                          filter $ fn (_)
                            hint-fn $ Fn (List Number) (-> Bool)
                            >
                              decode-map-as (rand) 'Number
                              , 0.43
                        picked $ pick-many available
                      &doseq (x picked) (swap! *grid assoc x true)
                      struct-with step
                        :points $ concat (:points step)
                          map picked $ fn (x)
                            hint-fn $ Fn (List Number) (-> TrailPoint)
                            TrailPoint :key k :position x
                        :pieces $ concat (:pieces step)
                          map picked $ fn (x)
                            hint-fn $ Fn (List Number) (-> TrailPiece)
                            TrailPiece :key k :from base :to x
              assoc result :points $ filter-not (:points result)
                fn (point)
                  hint-fn $ Fn TrailPoint $ -> Bool
                  let
                      directions $ expand-directions $ :position point
                      available $ filter-not directions $ fn (x)
                        hint-fn $ Fn (List Number) (-> Bool)
                        .unwrap-or (get @*grid x) false
                    empty? available
          :examples $ []
          :schema $ quote $ Fn (List TrailPoint) (-> TrailStep) (:features :js-ffi :state)
        'pick-many $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn pick-many (xs)
            if
              = 3 $ .len xs
              match
                decode-map-as (rand-int 3) 'Number
                0 $ slice xs 1
                1 $ []
                  .unwrap $ nth xs 0
                  .unwrap $ nth xs 2
                2 $ slice xs 0 $ Some 2
                _ xs
              , xs
          :examples $ []
          :schema $ quote $ Fn (List A)
            -> $ List A
            :generics A
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.grow-demo
          :require
            phlox.core :refer $ defcomp hslx rect circle text container path-graphics create-list
            app.comp.reset :refer $ comp-reset
            clojure.core.rrb-vector :refer $ catvec
            |shortid :as shortid
            app.util :refer $ add-path multiply-path rand-point rand rand-int
    'app.comp.harmono-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-harmono-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-harmono-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :controls $ -> (range 3)
                    map $ fn (i)
                      hint-fn $ Fn Number (-> phlox.schema/PhloxPropValue) (:features :js-ffi)
                      {}
                        :amplitude $ rand-point 40
                        :frequency $ decode-map-as (rand 10) (quote Number)
                        :phase 6
                        :damping $ decode-map-as (rand 2) (quote Number)
                  :steps 100
                  :base 0.01
                controls $ ->
                  phlox.util/prop-list-or state :controls $ []
                  map $ fn (c)
                    .unwrap-or (phlox.util/val->map c) ({})
                trail $ gen-trail controls (app.util/state-number state :steps) (app.util/state-number state :base)
              container
                {} $ :position $ [] 400 300
                render-controls cursor states state controls
                container ({})
                  path-graphics ([] 0 80)
                    concat
                      []
                        PathOp :move-to $ .unwrap-or (first trail) ([] 0 0)
                        PathOp :line-style (hslx 0 0 100) 1 1
                      -> (rest trail)
                        map $ fn (point) (PathOp :line-to point)
                  render-points cursor states state controls
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'gen-trail $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn gen-trail (controls steps base)
            -> (range steps)
              map $ fn (idx)
                let
                    t $ * idx base
                    final-point $ -> controls
                      map $ fn (control)
                        multiply-path
                          []
                            *
                              phlox.core/ffi-sin $ +
                                * t $ app.util/state-number control :frequency
                                app.util/state-number control :phase
                              app.util/ffi-pow app.util/ffi-e $ * -1 (app.util/state-number control :damping) t
                            , 0
                          phlox.util/prop-numbers-or control :amplitude $ [] 0 0
                      reduce ([] 0 0) add-path
                  , final-point
          :examples $ []
          :schema $ quote $ Fn
            List $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            , Number Number
              -> $ List $ List Number
              :features :js-ffi
        'render-controls $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-controls (cursor states state controls)
            container
              {} $ :position $ [] 0 -340
              comp-slider (app.util/child-states states :steps)
                {}
                  :position $ [] 0 0
                  :value $ app.util/state-number state :steps
                  :unit 10
                  :round? true
                  :min 0
                  :title |steps
                  :on-change $ fn (v d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ assoc state :steps v
              comp-slider (app.util/child-states states :base)
                {}
                  :position $ [] 140 0
                  :value $ app.util/state-number state :base
                  :unit 0.001
                  :round? false
                  :min 0
                  :title |base
                  :on-change $ fn (v d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! cursor $ assoc state :base v
              create-list :container ({})
                -> controls $ map-indexed $ fn (idx control)
                  phlox.core/child-pair idx $ container
                    {} $ :position $ []
                      - (* idx 140) 600
                      , 0
                    comp-slider
                      app.util/child-states states $ str |frequency: idx
                      {}
                        :position $ [] 140 0
                        :value $ app.util/state-number control :frequency
                        :unit 0.1
                        :round? true
                        :min 0
                        :title |frequency
                        :on-change $ fn (v d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          d! cursor $ assoc state :controls $ assoc controls idx (assoc control :frequency v)
                    comp-slider
                      app.util/child-states states $ str |phase: idx
                      {}
                        :position $ [] 140 50
                        :value $ app.util/state-number control :phase
                        :unit 0.1
                        :round? false
                        :min 0
                        :title |phase
                        :on-change $ fn (v d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          d! cursor $ assoc state :controls $ assoc controls idx (assoc control :phase v)
                    comp-slider
                      app.util/child-states states $ str |damping: idx
                      {}
                        :position $ [] 140 100
                        :value $ app.util/state-number control :damping
                        :unit 0.01
                        :round? false
                        :min 0
                        :title |damping
                        :on-change $ fn (v d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          d! cursor $ assoc state :controls $ assoc controls idx (assoc control :damping v)
          :examples $ []
          :schema $ quote $ Fn (List phlox.schema/PhloxChildKey) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue)
            List $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            -> phlox.schema/PhloxElement
            :features :io :js-ffi :state
        'render-points $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-points (cursor states state controls)
            create-list :container ({})
              -> controls $ map-indexed $ fn (idx control)
                phlox.core/child-pair idx $ comp-drag-point
                  app.util/child-states states $ str |amplitude: idx
                  {}
                    :position $ phlox.util/prop-numbers-or control :amplitude $ [] 0 0
                    :on-change $ fn (v d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :controls $ assoc controls idx (assoc control :amplitude v)
          :examples $ []
          :schema $ quote $ Fn (List phlox.schema/PhloxChildKey) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue)
            List $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
            -> phlox.schema/PhloxElement
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.harmono-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.util :refer $ rand-point rand-color add-path multiply-path rand
            phlox.comp.slider :refer $ comp-slider
            phlox.comp.drag-point :refer $ comp-drag-point
    'app.comp.oscillo-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-oscillo-control $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-oscillo-control (state states)
            container ({})
              create-list :container ({})
                -> ([] :m :n :step :unit)
                  map-indexed $ fn (idx param)
                    phlox.core/child-pair idx $ comp-slider (>> states param)
                      {}
                        :value $ app.util/state-number state param
                        :title $ to-string param
                        :position $ [] (* 140 idx) 0
                        :round? $ get-round? param
                        :unit $ match param (:unit 0.001) (:step 1) (_ 0.1)
                        :on-change $ fn (value d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          match (phlox.util/val->number value)
                            (:some num)
                              d! (phlox.util/prop-cursor states)
                                assoc state param $ match param
                                  :m $ &max 1 $ round num
                                  :n $ &max 1 $ round num
                                  :step $ &max 1 $ round num
                                  _ $ &max 0 num
                            (:none) &unit
              comp-button $ {} (:text |Random)
                :position $ [] 580 0
                :on-pointertap $ fn (e d!)
                  hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                  d! (phlox.util/prop-cursor states)
                    {}
                      :m $ decode-map-as (rand-int 40) (quote Number)
                      :n $ decode-map-as (rand-int 40) (quote Number)
                      :step 500
                      :unit 0.01
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-oscillo-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-oscillo-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data initial-state
              container ({})
                path-graphics ([] 400 360)
                  let
                      step $ app.util/state-number state :step
                      r 200
                      m $ app.util/state-number state :m
                      n $ app.util/state-number state :n
                      unit $ app.util/state-number state :unit
                      trail $ -> (range step)
                        map $ fn (idx)
                          let
                              t $ * idx unit
                            []
                              * r $ phlox.core/ffi-cos $ * m t
                              * r $ phlox.core/ffi-sin $ * n t
                    concat
                      []
                        PathOp :move-to $ .unwrap-or (first trail) ([] 0 0)
                        PathOp :line-style (rand-color) 2 1
                      -> trail rest $ map $ fn (point) (PathOp :line-to point)
                comp-oscillo-control state states
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'get-round? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-round? (param) (not= param :unit)
          :examples $ []
          :schema $ quote $ Fn Tag (-> Bool)
        'initial-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def initial-state
            {} (:step 1000) (:unit 0.01) (:m 13) (:n 3)
          :examples $ []
          :schema $ quote $ Map Tag Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.oscillo-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.util :refer $ rand-point rand-color rand rand-int
            phlox.comp.button :refer $ comp-button
            phlox.comp.slider :refer $ comp-slider
    'app.comp.rects-demo $ %{} 'FileEntry
      :defs $ {} $ 'comp-rects-demo
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-rects-demo (touch-key)
            container ({})
              create-list :container
                {} $ :position $ [] 40 40
                -> (range 10)
                  mapcat $ fn (x)
                    hint-fn $ Fn Number $ ->
                      List $ Tuple phlox.schema/PhloxChildKey phlox.schema/PhloxChild
                    -> (range 10)
                      map $ fn (y)
                        phlox.core/child-pair (str x |+ y)
                          container
                            {} $ :position $ [] (* x 60) (* y 60)
                            rect $ {}
                              :size $ []
                                * 15 $ decode-map-as (rand-int 16) 'Number
                                * 15 $ decode-map-as (rand-int 16) 'Number
                              :angle $ * 45 $ decode-map-as (rand-int 4) 'Number
                              :position $ []
                                * 15 $ decode-map-as (rand-int 4) 'Number
                                * 15 $ decode-map-as (rand-int 4) 'Number
                              :line-style $ {}
                                :color $ decode-map-as
                                  rand $ hslx 0 0 100
                                  , 'Number
                                :width $ decode-map-as (rand-int 4) 'Number
                                :alpha 1
                              :alpha 1
                            rect $ {}
                              :size $ []
                                * 15 $ decode-map-as (rand-int 5) 'Number
                                * 15 $ decode-map-as (rand-int 5) 'Number
                              :position $ []
                                * 15 $ decode-map-as (rand-int 6) 'Number
                                * 15 $ decode-map-as (rand-int 6) 'Number
                              :fill $ decode-map-as
                                rand $ hslx 0 0 100
                                , 'Number
                              :angle $ * 45 $ decode-map-as (rand-int 4) 'Number
                              :alpha 0.9
                            rect $ {}
                              :size $ []
                                * 15 $ inc $ decode-map-as (rand-int 2) 'Number
                                * 15 $ inc $ decode-map-as (rand-int 2) 'Number
                              :position $ []
                                * 15 $ decode-map-as (rand-int 16) 'Number
                                * 15 $ decode-map-as (rand-int 16) 'Number
                              :angle $ * 45 $ decode-map-as (rand-int 4) 'Number
                              :alpha $ decode-map-as (rand 1) 'Number
                              :line-style $ {}
                                :color $ decode-map-as
                                  rand $ hslx 0 0 100
                                  , 'Number
                                :width 2
                                :alpha 1
              comp-reset $ [] -40 40
          :examples $ []
          :schema $ quote $ Fn Nil (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.rects-demo
          :require
            phlox.core :refer $ defcomp hslx g rect circle text container graphics create-list
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point rand rand-int
    'app.comp.reset $ %{} 'FileEntry
      :defs $ {} $ 'comp-reset
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-reset (position)
            container
              {} $ :position position
              rect $ {}
                :position $ [] 0 0
                :size $ [] 80 40
                :fill $ hslx 0 0 40
                :on $ {} $ :pointertap
                  fn (e d!)
                    hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                    d! :touch
              text $ {} (:text |Refresh)
                :position $ [] 8 6
                :style $ {} (:font-family style/font-fancy)
                  :fill $ hslx 0 0 100
                  :font-size 20
          :examples $ []
          :schema $ quote $ Fn (List Number) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.reset
          :require
            phlox.core :refer $ defcomp hslx rect circle text container graphics create-list
            app.style :as style
    'app.comp.rotate-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-rotate-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-rotate-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :points $ -> (range 12)
                    map $ fn (idx)
                      []
                        + 200 $ decode-map-as (rand 100) (quote Number)
                        decode-map-as (rand 100) (quote Number)
                  :steps 18
                  :base 20
                  :alpha 1
                points $ ->
                  phlox.util/prop-list-or state :points $ []
                  map $ fn (p)
                    .unwrap-or (phlox.util/val->numbers p) ([] 0 0)
              container
                {} $ :position $ [] 240 400
                create-list :container ({})
                  ->
                    range $ app.util/state-number state :steps
                    map $ fn (idx)
                      phlox.core/child-pair idx $ path-graphics-with
                        {} $ :angle $ * idx (app.util/state-number state :base)
                        gen-trail points $ app.util/state-number state :alpha
                create-list :container ({})
                  -> points $ map-indexed $ fn (idx point)
                    phlox.core/child-pair idx $ comp-drag-point (app.util/child-states states idx)
                      {} (:position point)
                        :fill $ hslx
                          cond
                              < idx 4
                              , 0
                            (< idx 8) 120
                            true 240
                          , 100 70
                        :on-change $ fn (v d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          match (phlox.util/val->numbers v)
                            (:some pt)
                              d! cursor $ assoc state :points $ assoc points idx pt
                            (:none) &unit
                create-list :container ({})
                  -> ([] :steps :base :alpha)
                    map-indexed $ fn (idx param)
                      phlox.core/child-pair param $ comp-slider (app.util/child-states states param)
                        {}
                          :title $ to-string param
                          :value $ app.util/state-number state param
                          :unit $ match param (:steps 0.4) (:alpha 0.004) (:base 0.2) (_ 1)
                          :round? $ get-round? param
                          :on-change $ fn (v d!)
                            hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                            match (phlox.util/val->number v)
                              (:some num)
                                d! cursor $ assoc state param $ match param
                                  :steps $ &max 1 $ round num
                                  :alpha $ &max 0 $ &min 1 num
                                  _ num
                              (:none) &unit
                          :position $ []
                            + -400 $ * idx 140
                            , -440
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'gen-trail $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn gen-trail (points alpha)
            []
              PathOp :move-to $ .unwrap $ get points 0
              PathOp :line-style (hslx 0 100 70) 2 alpha
              PathOp :bezier-to
                .unwrap $ get points 1
                .unwrap $ get points 2
                .unwrap $ get points 3
              PathOp :move-to $ .unwrap $ get points 4
              PathOp :line-style (hslx 120 100 70) 2 alpha
              PathOp :bezier-to
                .unwrap $ get points 5
                .unwrap $ get points 6
                .unwrap $ get points 7
              PathOp :move-to $ .unwrap $ get points 8
              PathOp :line-style (hslx 240 100 70) 2 alpha
              PathOp :bezier-to
                .unwrap $ get points 9
                .unwrap $ get points 10
                .unwrap $ get points 11
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            , Number
              -> $ List PathOp
              :features :js-ffi
        'get-round? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-round? (param) (= param :steps)
          :examples $ []
          :schema $ quote $ Fn Tag (-> Bool)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.rotate-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics-with create-list
            phlox.schema :refer $ PathOp
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point rand rand-int
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
    'app.comp.satellite-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-number-controls $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-number-controls (state states)
            let
                cursor $ phlox.util/prop-cursor states
                selected $ app.util/state-number state :selected
                segments $ ->
                  phlox.util/prop-list-or state :segments $ []
                  map $ fn (s)
                    .unwrap-or (phlox.util/val->numbers s) ([] 0 0)
                segment $ .unwrap-or (get segments selected) ([] 0 0)
              container ({})
                comp-slider (>> states :unit)
                  {}
                    :value $ app.util/state-number state :unit
                    :unit 0.1
                    :min 0
                    :title |unit
                    :on-change $ fn (result d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :unit result
                comp-slider (>> states :selected)
                  {} (:value selected)
                    :position $ [] 140 0
                    :unit 0.1
                    :round? true
                    :min 0
                    :max $ dec $ .len segments
                    :title |selected
                    :on-change $ fn (result d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :selected result
                comp-slider (>> states :from)
                  {}
                    :value $ .unwrap-or (first segment) 0
                    :position $ [] 280 0
                    :unit 1
                    :round? true
                    :title "|from angle"
                    :on-change $ fn (result d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match (phlox.util/val->number result)
                        (:some num)
                          d! cursor $ assoc state :segments $ assoc segments selected (assoc segment 0 num)
                        (:none) &unit
                comp-slider (>> states :to)
                  {}
                    :value $ .unwrap-or (last segment) 0
                    :position $ [] 420 0
                    :unit 1
                    :round? true
                    :min 0
                    :max 360
                    :title |range
                    :on-change $ fn (result d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      match (phlox.util/val->number result)
                        (:some num)
                          d! cursor $ assoc state :segments $ assoc segments selected (assoc segment 1 num)
                        (:none) &unit
                comp-button $ {} (:text |Add)
                  :position $ [] 600 0
                  :on $ {} $ :pointertap
                    fn (e d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ -> state
                        assoc :segments $ conj segments $ []
                          decode-map-as (rand-int 360) 'Number
                          decode-map-as (rand-int 360) 'Number
                        assoc :selected $ .len segments
                comp-button $ {} (:text |Remove)
                  :position $ [] 660 0
                  :on $ {} $ :pointertap
                    fn (e d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ -> state
                        assoc :segments $ if
                          < (.len segments) 2
                          , segments $ butlast segments
                        assoc :selected 0
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-satellite-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-satellite-demo (states)
            let
                state $ phlox.util/prop-map-or states :data $ {} (:unit 20)
                  :segments $ [] ([] 0 100) ([] 50 200) ([] 100 180)
                  :selected 0
                segments $ ->
                  phlox.util/prop-list-or state :segments $ []
                  map $ fn (s)
                    .unwrap-or (phlox.util/val->numbers s) ([] 0 0)
                ratio $ * phlox.math/ffi-pi $ / 1 180
                rad $ fn (x)
                  hint-fn $ Fn Number $ -> Number
                  * x ratio
              container ({}) (comp-number-controls state states)
                create-list :container
                  {} $ :position $ [] 400 400
                  -> segments $ map-indexed $ fn (idx segment)
                    phlox.core/child-pair idx $ let
                        r $ + 10 $ * idx (app.util/state-number state :unit)
                        th $ .unwrap-or (first segment) 0
                        a $ .unwrap-or (first segment) 0
                        b $ .unwrap-or (last segment) 0
                      phlox.core/path-graphics-with ({})
                        []
                          phlox.schema/PathOp :line-style
                            if
                              = idx $ app.util/state-number state :selected
                              hslx 0 0 100
                              hslx 20 80 70
                            if
                              = idx $ app.util/state-number state :selected
                              , 2 2
                            , 1
                          phlox.schema/PathOp :arc
                            []
                              * r $ phlox.core/ffi-cos $ rad th
                              * r $ phlox.core/ffi-sin $ rad th
                            , 4 $ [] 0 360
                          phlox.schema/PathOp :arc ([] 0 0) r $ [] a $ + a b
                          phlox.schema/PathOp :arc
                            []
                              * r $ phlox.core/ffi-cos $ rad (+ a b)
                              * r $ phlox.core/ffi-sin $ rad (+ a b)
                            , 4 $ [] 0 360
                          phlox.schema/PathOp :end-fill
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.satellite-demo
          :require
            phlox.core :refer $ defcomp >> hslx g rect circle text container graphics create-list
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point rand rand-int
            phlox.comp.slider :refer $ comp-slider
            phlox.comp.button :refer $ comp-button
    'app.comp.snowflake-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-snowflake-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-snowflake-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {} (:steps 1)
                  :points $ [] ([] 0 300) ([] 140 300)
                  :shaking? false
                points $ ->
                  phlox.util/prop-list-or state :points $ []
                  map $ fn (p)
                    .unwrap-or (phlox.util/val->numbers p) ([] 0 0)
              container ({})
                container
                  {} $ :position $ [] -100 -60
                  comp-button $ {} (:text |Add)
                    :position $ [] -60 0
                    :on $ {} $ :pointertap
                      fn (e d!)
                        hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        let
                            tail $ .unwrap-or (last points) ([] 0 0)
                          d! cursor $ assoc state :points $ conj (butlast points)
                            add-path tail $ [] -80 -60
                            , tail
                  comp-button $ {} (:text |Reduce)
                    :position $ [] 0 0
                    :on $ {} $ :pointertap
                      fn (e d!)
                        hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        d! cursor $ assoc state :points $ if
                          <= (.len points) 2
                          , points
                            conj
                              butlast $ butlast points
                              .unwrap-or (last points) ([] 0 0)
                  comp-slider (app.util/child-states states :steps)
                    {}
                      :value $ app.util/state-number state :steps
                      :position $ [] 80 0
                      :unit 0.1
                      :title |Steps
                      :min 0
                      :max $ if
                        >= 3 $ .len points
                        , 12 6
                      :round? true
                      :on-change $ fn (value d!)
                        hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                        d! cursor $ assoc state :steps value
                  comp-switch $ {}
                    :value $ phlox.util/prop-bool-or state :shaking? false
                    :position $ [] 200 0
                    :title |Shake
                    :on-change $ fn (v d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :shaking? v
                path-graphics ([] 0 0)
                  let
                      trail $ fold-curve points (app.util/state-number state :steps) (phlox.util/prop-bool-or state :shaking? false)
                    concat
                      []
                        PathOp :move-to $ .unwrap-or (first trail) ([] 0 0)
                        PathOp :line-style (hslx 0 0 100) 1 1
                      -> (rest trail)
                        map $ fn (point) (PathOp :line-to point)
                create-list :container ({})
                  -> points $ map-indexed $ fn (idx point)
                    phlox.core/child-pair idx $ comp-drag-point (app.util/child-states states idx)
                      {} (:position point)
                        :title $ str |p idx
                        :alpha 0.5
                        :color $ hslx 300 80 50
                        :on-change $ fn (position d!)
                          hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                          match (phlox.util/val->numbers position)
                            (:some pt)
                              d! cursor $ assoc state :points $ assoc points idx pt
                            (:none) &unit
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'fold-curve $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn fold-curve (points steps shaking?)
            let
                first-point $ .unwrap-or (first points) ([] 0 0)
                template-points $ -> (rest points)
                  map $ fn (point)
                    hint-fn $ Fn (List Number)
                      -> $ List Number
                    subtract-path point first-point
                template-path $ .unwrap-or (last template-points) ([] 1 0)
                inverted $ divide-path ([] 1 0) template-path
              loop
                  t steps
                  acc points
                if (<= t 0) acc $ recur (dec t)
                  let
                      acc-vec acc
                    concat
                      [] $ .unwrap-or (first acc-vec) ([] 0 0)
                      -> (rest acc-vec)
                        map-indexed $ fn (idx point)
                          hint-fn $ Fn Number (List Number)
                            -> $ List $ List Number
                            :features :js-ffi
                          let
                              from $ .unwrap $ get acc-vec idx
                            -> template-points $ map $ fn (pi)
                              hint-fn $ Fn (List Number)
                                -> $ List Number
                              add-path from $ multiply-path (subtract-path point from)
                                if
                                  and shaking? $ odd? idx
                                  invert-y $ multiply-path pi inverted
                                  multiply-path pi inverted
                        mapcat identity
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            , Number Bool
              -> $ List $ List Number
              :features :js-ffi
        'odd? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn odd? (n)
            not= 0 $ &number:rem n 2
          :examples $ []
          :schema $ quote $ Fn Number (-> Bool)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.snowflake-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.comp.reset :refer $ comp-reset
            app.util :refer $ rand-point add-path subtract-path divide-x multiply-path divide-path invert-y
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.button :refer $ comp-button
            phlox.comp.slider :refer $ comp-slider
            phlox.comp.switch :refer $ comp-switch
    'app.comp.sun-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-sun-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-sun-demo (touch-key)
            container
              {} $ :position $ [] 40 200
              comp-reset $ [] -200 -200
              create-list :container
                {} $ :position $ [] 200 40
                -> (range 200)
                  map $ fn (x)
                    phlox.core/child-pair x $ path-graphics-with
                      {}
                        :position $ [] 0 0
                        :rotation $ * 0.010 phlox.math/ffi-pi x
                      generate-line-ops
          :examples $ []
          :schema $ quote $ Fn Nil (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'generate-line-ops $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn generate-line-ops ()
            let
                x0 2
                ops $ [] $ PathOp :move-to
                  []
                    + x0 $ * 400 $ phlox.core/ffi-random
                    , 0
              loop
                  acc ops
                  x x0
                if (> x 300) acc $ let
                    x1 $ + x $ * 80 (phlox.core/ffi-random)
                    x2 $ + x1 $ + 4
                      * 8 $ phlox.core/ffi-random
                  recur
                    conj acc
                      PathOp :line-style
                        * (phlox.core/ffi-random) (hslx 0 0 100)
                        if (< x2 160) 2 3
                        if (< x2 80) 0.2 0.9
                      PathOp :line-to $ [] x1 0
                      PathOp :move-to $ [] x2 0
                    , x2
          :examples $ []
          :schema $ quote $ Fn
            -> $ List PathOp
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.sun-demo
          :require
            phlox.core :refer $ defcomp hslx rect circle text container path-graphics-with create-list
            phlox.schema :refer $ PathOp
            app.comp.reset :refer $ comp-reset
    'app.comp.tree-demo $ %{} 'FileEntry
      :defs $ {}
        'comp-tree-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-tree-demo (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ phlox.util/prop-map-or states :data $ {}
                  :p1 $ [] 0.7 0.2
                  :p2 $ [] 0.84 0.15
                  :p0 $ [] 3 -80
                p0 $ phlox.util/prop-numbers-or state :p0 $ [] 3 -80
                p1 $ phlox.util/prop-numbers-or state :p1 $ [] 0.7 0.2
                p2 $ phlox.util/prop-numbers-or state :p2 $ [] 0.84 0.15
                base $ subtract-path ([] 0 0) p0
                factor-1 $ divide-path p1 base
                factor-2 $ divide-path p2 base
              container
                {} $ :position $ [] 0 200
                path-graphics ([] 0 0)
                  let
                      trail $ []
                        PathOp :move-to $ [] 0 0
                        PathOp :line-style (hslx 0 0 100) 1 1
                        PathOp :line-to p0
                    concat trail $ generate-branches p0 base 0 factor-1 factor-2
                comp-drag-point (>> states :p1)
                  {} (:position p1) (:radius 10)
                    :fill $ hslx 200 80 60
                    :alpha 0.4
                    :on-change $ fn (position d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :p1 position
                comp-drag-point (>> states :p2)
                  {} (:position p2) (:title |end) (:radius 10) (:alpha 0.4)
                    :fill $ hslx 200 80 60
                    :on-change $ fn (position d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :p2 position
                comp-drag-point (>> states :p0)
                  {} (:position p0) (:title |from) (:radius 10) (:alpha 0.5)
                    :fill $ hslx 100 90 80
                    :on-change $ fn (position d!)
                      hint-fn $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch $ -> Unit
                      d! cursor $ assoc state :p0 position
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'generate-branches $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn generate-branches (from arrow level factor-1 factor-2)
            let
                next-from $ add-path from arrow
                next-p1 $ add-path next-from $ multiply-path factor-1 arrow
                next-p2 $ add-path next-from $ multiply-path factor-2 arrow
                trail $ [] (PathOp :move-to next-p1) (PathOp :line-to next-from) (PathOp :line-to next-p2)
                too-deep? $ or (> level 8)
                  < (rough-size arrow) 4
              if too-deep? trail $ concat trail
                generate-branches next-from (multiply-path factor-1 arrow) (inc level) factor-1 factor-2
                generate-branches next-from (multiply-path factor-2 arrow) (inc level) factor-1 factor-2
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number) Number (List Number) (List Number)
            -> $ List PathOp
            :features :js-ffi
        'should-shrink? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn should-shrink? (level)
            cond
                < level 4
                , false
              (> level 8) true
              true $ >
                decode-map-as (rand 2) 'Number
                , 1.4
          :examples $ []
          :schema $ quote $ Fn Number (-> Bool)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.tree-demo
          :require
            phlox.core :refer $ defcomp >> hslx rect circle text container path-graphics create-list
            phlox.schema :refer $ PathOp
            app.util :refer $ add-path multiply-path subtract-path divide-path rough-size rand
            phlox.comp.drag-point :refer $ comp-drag-point
    'app.comp.walking-demo $ %{} 'FileEntry
      :defs $ {}
        '*grid $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *grid ({})
          :examples $ []
          :schema $ quote $ Ref
            Map (List Number) Bool
        'comp-walking-demo $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-walking-demo (touch-key)
            let
                trails $ generate-trails
              container ({})
                create-list :container
                  {} $ :position $ [] 200 0
                  -> trails $ map-indexed $ fn (idx trail)
                    phlox.core/child-pair idx $ path-graphics ([] 0 0) (get-trail-ops trail)
                comp-reset $ [] 0 0
          :examples $ []
          :schema $ quote $ Fn Nil (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'expand-directions $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn expand-directions (base)
            []
              add-path base $ [] 0 -1
              add-path base $ [] 0 1
              add-path base $ [] 1 0
              add-path base $ [] -1 0
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ List $ List Number
        'generate-trails $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn generate-trails ()
            reset! *grid $ {}
            let
                trails $ -> (range 280)
                  map $ fn (x)
                    [] $ rand-point 80
                  distinct
              &doseq (p trails)
                swap! *grid assoc
                  .unwrap $ first p
                  , true
              loop
                  idx 120
                  acc trails
                if (= 0 idx) acc $ recur (dec idx) (iterate-trails acc)
          :examples $ []
          :schema $ quote $ Fn
            -> $ List $ List (List Number)
            :features :state
        'get-trail-ops $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-trail-ops (trail)
            let
                zoom-in $ [] 6 0
              concat
                []
                  phlox.schema/PathOp :move-to $ multiply-path
                    .unwrap-or (first trail) ([] 0 0)
                    , zoom-in
                  phlox.schema/PathOp :line-style
                    decode-map-as
                      rand-int $ hslx 0 0 90
                      , 'Number
                    , 2 1
                -> trail rest $ map $ fn (stop)
                  phlox.schema/PathOp :line-to $ multiply-path stop zoom-in
          :examples $ []
          :schema $ quote $ Fn
            List $ List Number
            -> $ List phlox.schema/PathOp
            :features :js-ffi
        'iterate-trails $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn iterate-trails (trails)
            -> trails $ map $ fn (trail)
              hint-fn $ Fn
                List $ List Number
                -> $ List $ List Number
              let
                  pick-next $ fn (base)
                    hint-fn $ Fn (List Number)
                      -> $ List $ List Number
                    let
                        directions $ expand-directions base
                        available $ -> directions $ filter-not
                          fn (x)
                            hint-fn $ Fn (List Number) (-> Bool)
                            .unwrap-or (get @*grid x) false
                      if
                        not $ empty? available
                        let
                            picked $ pick-one available
                          swap! *grid assoc picked true
                          [] picked
                        []
                let
                    tail-next $ pick-next $ .unwrap-or (last trail) ([] 0 0)
                    head-next $ pick-next $ .unwrap-or (first trail) ([] 0 0)
                  concat head-next trail tail-next
          :examples $ []
          :schema $ quote $ Fn
            List $ List $ List Number
            -> $ List $ List (List Number)
            :features :state
        'pick-one $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn pick-one (xs)
            .unwrap $ nth xs $ decode-map-as
              rand-int $ .len xs
              , 'Number
          :examples $ []
          :schema $ quote $ Fn (List A) (-> A) (:generics A) (:features :js-ffi)
        'rand-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-point (n)
            []
              decode-map-as (rand-int n) 'Number
              decode-map-as (rand-int n) 'Number
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ List Number
            :features :js-ffi
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.walking-demo
          :require
            phlox.core :refer $ defcomp hslx rect circle text container path-graphics create-list
            app.util :refer $ add-path multiply-path rand rand-int rand-nth
            app.comp.reset :refer $ comp-reset
            clojure.core.rrb-vector :refer $ catvec
    'app.config $ %{} 'FileEntry
      :defs $ {} $ 'site
        %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/circling-tree/) (:title "|Circling Tree") (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |circling-tree)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
          :require $ |mobile-detect :default mobile-detect
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            match (app.schema/normalize-op op)
              (:some action)
                do
                  match action
                    (:states _ _) &unit
                    _ $ println |dispatch! op
                  let
                      op-id $ decode-map-as (shortid/generate) (quote String)
                      op-time $ app.util/ffi-date-now
                    reset! *store $ updater @*store action op-id op-time
                  , &unit
              (:none) &unit
          :examples $ []
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (; js/console.log PIXI)
            -> (calcit.js/new FontFaceObserver "|Josefin Sans") (phlox.core/ffi-load-font)
              phlox.core/ffi-then $ fn (e) (render-app!)
            add-watch! *store :change $ fn (s p) (render-app!)
            ; println |code $ -> @phlox-core/*app .-renderer .-plugins .-interaction .-interactionFrequency
            when mobile? (render-control!) (start-control-loop! 8 on-control-event)
            println "|App Started"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-phlox-caches!) (remove-watch! *store :change)
                add-watch! *store :change $ fn (store prev) (render-app!)
                render-app!
                when mobile? (replace-control-loop! 8 on-control-event) (render-control!)
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit)
                  hud-ok! |ok~ |Ok
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
                hud-err! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (comp-container @*store) dispatch! $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require (|pixi.js :as PIXI)
            phlox.core :refer $ render! clear-phlox-caches! on-control-event
            app.comp.container :refer $ comp-container
            app.schema :as schema
            |shortid :as shortid
            app.updater :refer $ updater
            |fontfaceobserver-es :default FontFaceObserver
            phlox.core :as phlox-core
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            phlox.config :refer $ dev? mobile?
            touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'CursorKey $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion CursorKey Tag String Number
          :examples $ []
          :schema $ quote UnionDef
        'KeyedChild $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion KeyedChild String phlox.schema/PhloxElement
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op (:tab Tag) (:touch Nil)
            :states (List PhloxChildKey) PhloxPropValue
          :examples $ []
          :schema $ quote EnumDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :tab $ Option Tag
            :touch-key Nil
            :states $ Map PhloxChildKey PhloxPropValue
          :examples $ []
          :schema $ quote StructDef
        'normalize-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-op (op)
            match op
              (:states cursor s-opt)
                match s-opt
                  (:some s)
                    Some $ Op :states cursor s
                  (:none) None
              (:op op-tag data-opt)
                match op-tag
                  :tab $ match data-opt
                    (:some v)
                      match (val->tag v)
                        (:some tab)
                          Some $ Op :tab tab
                        (:none) (raise "|Expected tag for :tab op")
                    (:none) (raise "|Missing tag for :tab op")
                  :touch $ Some $ Op :touch nil
                  _ $ raise "|Unknown application operation"
          :examples $ []
          :schema $ quote $ Fn PhloxOp
            -> $ Option Op
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :tab None :touch-key nil :states $ {}
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
          :require
            phlox.schema :refer $ PhloxChildKey PhloxPropValue PhloxOp
            phlox.util :refer $ val->tag
    'app.style $ %{} 'FileEntry
      :defs $ {} $ 'font-fancy
        %{} 'CodeEntry (:doc |)
          :code $ quote $ def font-fancy "|Josefin Sans, Helvetica Neue, sans-serif"
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.style
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op _op-id _op-time)
            match op
              (:tab tab)
                assoc store :tab $ Some tab
              (:touch token) (assoc store :touch-key token)
              (:states cursor state)
                assoc store :states $ assoc-state-path (:states store) (conj cursor :data) state
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ phlox.cursor :refer $ assoc-state-path
    'app.util $ %{} 'FileEntry
      :defs $ {}
        'DateHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait DateHost
            .now! $ Fn app.util/DateHost $ -> Number
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :now! |now
          :schema $ quote Trait
        'add-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn add-path (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ [] (+ a x) (+ b y)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
        'child-states $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn child-states (states key) (phlox.core/>> states key)
          :examples $ []
          :schema $ quote $ Fn (Map PhloxChildKey PhloxPropValue) PhloxChildKey
            -> $ Map PhloxChildKey PhloxPropValue
        'divide-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn divide-path (p1 p2)
            let[] (x y) p1 $ let[] (a b) p2 $ let
                inverted $ / 1 $ + (* a a) (* b b)
              []
                * inverted $ + (* x a) (* y b)
                * inverted $ - (* y a) (* x b)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
        'divide-x $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn divide-x (point x)
            []
              /
                .unwrap-or (first point) 0
                , x
              /
                .unwrap-or (last point) 0
                , x
          :examples $ []
          :schema $ quote $ Fn (List Number) Number
            -> $ List Number
        'ffi-date-now $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-date-now ()
            decode-map-as (js/Date.now) 'Number
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'ffi-e $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def ffi-e (ffi-math-e)
          :examples $ []
          :schema $ quote Number
        'ffi-math-e $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-math-e () (decode-map-as js/Math.E 'Number)
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'ffi-performance-now $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-performance-now ()
            decode-map-as (js/performance.now) 'Number
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'ffi-pow $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-pow (base exponent)
            decode-map-as (js/Math.pow base exponent) 'Number
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number) (:features :js-ffi)
        'ffi-request-fullscreen $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-request-fullscreen ()
            browser/element-request-fullscreen! $ .unwrap $ browser/document-body
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi)
        'ffi-round $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ffi-round (value)
            decode-map-as (js/Math.round value) 'Number
          :examples $ []
          :schema $ quote $ Fn Number (-> Number) (:features :js-ffi)
        'first-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn first-list (xs)
            match (first xs)
              (:none) ([])
              (:some child) child
          :examples $ []
          :schema $ quote $ Fn
            List $ List A
            -> $ List A
            :generics A
        'invert-y $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn invert-y (pair)
            let[] (x y) pair $ [] x $ negate y
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ List Number
        'last-list $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn last-list (xs)
            match (last xs)
              (:none) ([])
              (:some child) child
          :examples $ []
          :schema $ quote $ Fn
            List $ List A
            -> $ List A
            :generics A
        'multiply-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn multiply-path (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ []
              - (* a x) (* b y)
              + (* a y) (* b x)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
        'rand $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand (& xs)
            let
                f0 $ js-cast std/rand $ Fn (-> Number)
                f1 $ js-cast std/rand $ Fn Number (-> Number)
                f2 $ js-cast std/rand $ Fn Number Number (-> Number)
              match (first xs)
                (:none) (f0)
                (:some n)
                  match (nth xs 1)
                    (:none) (f1 n)
                    (:some m) (f2 n m)
          :examples $ []
          :schema $ quote $ Fn (& Number) (-> Number) (:features :js-ffi)
        'rand-color $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-color ()
            decode-map-as (rand-int 0xffffff) 'Number
          :examples $ []
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'rand-int $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-int (& xs)
            let
                f0 $ js-cast std/rand_int $ Fn (-> Number)
                f1 $ js-cast std/rand_int $ Fn Number (-> Number)
                f2 $ js-cast std/rand_int $ Fn Number Number (-> Number)
              match (first xs)
                (:none) (f0)
                (:some n)
                  match (nth xs 1)
                    (:none) (f1 n)
                    (:some m) (f2 n m)
          :examples $ []
          :schema $ quote $ Fn (& Number) (-> Number) (:features :js-ffi)
        'rand-nth $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-nth (xs)
            .unwrap $ nth xs $ decode-map-as
              rand-int $ .len xs
              , 'Number
          :examples $ []
          :schema $ quote $ Fn (List A) (-> A) (:generics A) (:features :js-ffi)
        'rand-point $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rand-point (n & ms)
            let
                m $ .unwrap-or (first ms) n
              []
                -
                  ffi-round $ * 0.2 n
                  decode-map-as (rand-int n) 'Number
                -
                  ffi-round $ * 0.2 m
                  decode-map-as (rand-int m) 'Number
          :examples $ []
          :schema $ quote $ Fn Number (& Number)
            -> $ List Number
            :features :js-ffi
        'rough-size $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rough-size (pair)
            let[] (x y) pair $ + (phlox.core/ffi-abs x) (phlox.core/ffi-abs y)
          :examples $ []
          :schema $ quote $ Fn (List Number) (-> Number)
        'state-number $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn state-number (state key)
            .unwrap $ prop-number state key
          :examples $ []
          :schema $ quote $ Fn (Map PhloxChildKey PhloxPropValue) PhloxChildKey (-> Number)
        'subtract-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn subtract-path (p1 p2)
            let[] (a b) p1 $ let[] (x y) p2 $ [] (- a x) (- b y)
          :examples $ []
          :schema $ quote $ Fn (List Number) (List Number)
            -> $ List Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.util
          :require (js-ffi.browser :as browser)
            phlox.schema :refer $ PhloxChildKey PhloxPropValue
            phlox.util :refer $ prop-number
            |@calcit/std :as std
