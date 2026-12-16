# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: An NFA uses the same struct as DFA but each transition can lead to multiple states instead of just one. empty or missing transitions means no move. ε transitions are stored separately in :eps. When converting to DFA set of NFA states becomes sorted tuple such as [:q0 :q1] so equal sets have the same key. I didn't need to change accepts? because it works with tuples like normal states.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Each DFA state represents subset of the NFA states. With n NFA states there are at most 2^n possible subsets because each state can either be included or not included. Therefore the DFA can have at most 2^n states. This is the upper bound

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember the last 3 symbols to know whether third from the end is a. There are 2^3=8 possible combinations. Each combination is distinguishable from others using suitable suffix. Therefore all 8 states are necessary meaning the smallest possible DFA has 8 states

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: Half of the 16 subsets are never reached: 8 subsets that do not contain q0 including empty set. This is because the start state is {q0} and q0 loops on both a and b. So every transition keeps q0 in the subset. Therefore only 8 subsets can be reached

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε closure of set includes the states themselves and all states reachable through ε transitions.
   I apply it in two places
   1. at the start using {q0}.
   2. After every symbol is read
      Both nfa-accepts? and nfa to dfa use the same move function so ε closures are handled automatically in both

Sources and help used (if any): I have used Claude AI for help
