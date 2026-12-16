# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# An NFA is a struct like a DFA, but each cell of :delta is a LIST of states.
# Optional :eps maps a state to the states it reaches by one ε-transition.
# A DFA state built from a set of NFA states is a sorted tuple, e.g. [:q0 :q1].

(import ../dfa/dfa)

(defn- as-subset
  "A set of NFA states as a sorted tuple without duplicates, usable as a table key."
  [states]
  (tuple ;(sorted (distinct states))))

(defn- closure
  "The ε-closure of `states`: them plus every state reachable by ε-moves only."
  [nfa states]
  (def eps (or (nfa :eps) {}))
  (def seen @{})
  (def stack (array ;states))
  (while (not (empty? stack))
    (def q (array/pop stack))
    (unless (seen q)
      (put seen q true)
      (each r (get eps q []) (array/push stack r))))
  (as-subset (keys seen)))

(defn- move
  "All states reachable from `states` on `byte`, then ε-closed."
  [nfa states byte]
  (def out @[])
  (each q states
    (each r (get (get (nfa :delta) q {}) byte [])
      (array/push out r)))
  (closure nfa out))

(defn- accepting?
  "True when the set `states` contains an accepting NFA state."
  [nfa states]
  (if (find |(index-of $ (nfa :accept)) states) true false))

(defn nfa-accepts?
[nfa input]
(var current (closure nfa [(nfa :start)]))
(each byte input
  (if (index-of byte (nfa :alphabet))
    (set current (move nfa current byte))
    (do (set current []) (break))))
(accepting? nfa current))

(defn nfa->dfa
[nfa]
(def start (closure nfa [(nfa :start)]))
(def delta @{start @{}})
(def states @[])
(def todo @[start])
(while (not (empty? todo))
  (def s (array/pop todo))
  (array/push states s)
  (def row @{})
  (each byte (nfa :alphabet)
    (def t (move nfa s byte))
    (put row byte t)
    (unless (has-key? delta t)
      (put delta t @{})
      (array/push todo t)))
  (put delta s row))
{:states states
 :alphabet (nfa :alphabet)
 :start start
 :accept (filter |(accepting? nfa $) states)
 :delta delta})

# Words whose third symbol from the end is `a`, over {a, b}.
(def third-from-end-a
{:states [:q0 :q1 :q2 :q3]
 :alphabet "ab"
 :start :q0
 :accept [:q3]
 :delta {:q0 {97 [:q0 :q1] 98 [:q0]}
         :q1 {97 [:q2] 98 [:q2]}
         :q2 {97 [:q3] 98 [:q3]}
         :q3 {}}})

# Words that end with `ab`, over {a, b}.
(def ends-with-ab-nfa
{:states [:p0 :p1 :p2]
 :alphabet "ab"
 :start :p0
 :accept [:p2]
 :delta {:p0 {97 [:p0 :p1] 98 [:p0]}
         :p1 {98 [:p2]}
         :p2 {}}})

# Bonus: a*b*. s0 loops on a, s1 loops on b, an ε-move goes from s0 to s1.
(def a-star-b-star
{:states [:s0 :s1]
 :alphabet "ab"
 :start :s0
 :accept [:s1]
 :delta {:s0 {97 [:s0]}
         :s1 {98 [:s1]}}
 :eps {:s0 [:s1]}})

# Bonus: a+ | b+. From the start, ε-moves choose the a-branch or the b-branch.
(def a-plus-or-b-plus
{:states [:s :a0 :a1 :b0 :b1]
 :alphabet "ab"
 :start :s
 :accept [:a1 :b1]
 :delta {:a0 {97 [:a1]}
         :a1 {97 [:a1]}
         :b0 {98 [:b1]}
         :b1 {98 [:b1]}}
 :eps {:s [:a0 :b0]}})
 