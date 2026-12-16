# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts?
  "True when `dfa` accepts `input`. A byte outside the alphabet or a missing transition rejects."
  [dfa input]
  (var state (dfa :start))
  (each byte input
    (def row (get (dfa :delta) state))
    (set state (get row byte))
    (if (nil? state) (break)))
  (if (and state (index-of state (dfa :accept))) true false))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (if (all (fn [q]
             (all (fn [c] (not (nil? (get (get (dfa :delta) q) c))))
                  (dfa :alphabet)))
           (dfa :states))
    true
    false))

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (dfa :states)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:states [:even :odd]
   :alphabet "ab"
   :start :even
   :accept [:even]
   :delta {:even {97 :odd  98 :even}
           :odd  {97 :even 98 :odd}}})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:states [:r0 :r1 :r2]
   :alphabet "01"
   :start :r0
   :accept [:r0]
   :delta {:r0 {48 :r0 49 :r1}
           :r1 {48 :r2 49 :r0}
           :r2 {48 :r1 49 :r2}}})

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:states [:none :saw-a :saw-ab]
   :alphabet "ab"
   :start :none
   :accept [:saw-ab]
   :delta {:none   {97 :saw-a 98 :none}
           :saw-a  {97 :saw-a 98 :saw-ab}
           :saw-ab {97 :saw-a 98 :none}}})

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:states [:start :got-a :got-ab]
   :alphabet "ab"
   :start :start
   :accept [:got-ab]
   :delta {:start  {97 :got-a}
           :got-a  {98 :got-ab}
           :got-ab {}}})
