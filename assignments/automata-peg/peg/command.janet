# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      :d (range "09")
      # A word ends at a space or at the end of the line (nothing is consumed).
      :eow (+ (if " " 0) -1)

      # Keywords that stop a bare title.
      :kw (* (+ "due" "at" "for") :eow)

      # TITLE: quoted, with \" and \\ escapes, or bare words.
      :qchar (+ (* "\\\"" (constant "\""))
                (* "\\\\" (constant "\\"))
                (<- (if-not (set "\"\\") 1)))
      :quoted (* "\"" (% (some :qchar)) "\"" :eow)
      :word (* (! (set "#\"")) (! :kw) (some (if-not (set " \"") 1)))
      :bare (<- (* :word (any (* :S :word))))
      :title (* (constant :title) (+ :quoted :bare))

      # TAGS: zero or more #name, always captured as a list.
      :tag (* "#" (<- (some (+ (range "az" "09") "-"))) :eow)
      :tags (* (constant :tags) (group (any (* :S :tag))))

      # DATE YYYY-MM-DD, TIME HH:MM, DURATION NhMm | Nh | Mm.
      :month (+ (* "0" (range "19")) (* "1" (range "02")))
      :day (+ (* "0" (range "19")) (* (set "12") :d) (* "3" (set "01")))
      :date (/ (* (number (4 :d)) "-" (number :month) "-" (number :day) :eow)
               ,(fn [y m d] {:year y :month m :day d}))
      :hour (+ (* (set "01") :d) (* "2" (range "03")))
      :minute (* (range "05") :d)
      :time (/ (* (number :hour) ":" (number :minute) :eow)
               ,(fn [h m] {:hour h :minute m}))
      :n (number (some :d))
      :duration (* (+ (/ (* :n "h" :n "m") ,(fn [h m] (+ (* 60 h) m)))
                      (/ (* :n "h") ,(fn [h] (* 60 h)))
                      (* :n "m"))
                   :eow)
      :id (* (number (* (range "19") (any :d))) :eow)

      # Optional parts, each starting with the spaces before it.
      :at-time (* :S "at" :eow :S (constant :time) :time)
      :due (* :S "due" :eow :S (constant :date) :date (? :at-time))
      :for (* :S "for" :eow :S (constant :duration) :duration)
      :range (* (constant :range)
                (+ (* "today" (constant :today))
                   (* "week" (constant :week))
                   (* "all" (constant :all)))
                :eow)

      # The five commands. Each collects key/value captures into a struct.
      :add (* "add" :eow (constant :command) (constant :add)
              :S :title :tags (? :due) (? :for))
      :start (* "start" :eow (constant :command) (constant :start)
                :S :title :tags (? :at-time))
      :stop (* "stop" :eow (constant :command) (constant :stop) (? :at-time))
      :done (* "done" :eow (constant :command) (constant :done)
               :S (constant :id) :id)
      :list (* "list" :eow (constant :command) (constant :list)
               (? (* :S :range)) :tags)

      :command (/ (+ :add :start :stop :done :list) ,struct)
      :main (* :_ :command :_ -1)}))

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))