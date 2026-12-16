# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: A DFA is a Janet struct with 5 keys:
   :states – all states
   :alphabet – allowed symbols
   :start – starting state
   :accept – accepting states
   :delta – transition table showing where each symbol leads
   I chose this because it matches DFA definition and its similar to the parity lab. Each DFA is stored as one value so the same functions can work with any DFA

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: For the empty word nothing is read so automaton stays in its start state. Both start states (:even and :r0) are accepting states so empty word is accepted by both automata

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: The dead state :dead handles invalid transitions. It is reached when
   :start reads b
   :got-a reads a
   :got-ab reads a or b
   :dead stays in :dead on both a and b
   If byte is outside the alphabet the automaton should simply reject it not raise an error because it is not valid word in the language

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: All three states are different because we can find word that gives different results for each pair
   r0 and r1: The empty word is accepted by r0 but rejected by r1
   r0 and r2: The empty word is accepted by r0 but rejected by r2
   r1 and r2: The word 1 is accepted by r1 but rejected by r2
   Therefore no states can be merged meaning at least 3 states are needed for the DFA.

Sources and help used (if any): I have used claude AI for help
