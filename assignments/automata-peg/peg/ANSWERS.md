# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes the language is regular because all its parts can be described using regular expressions. there is no nesting or complex counting. a PEG is still better because it can do more than recognise the input: it can build the dictionary, convert numbers and handle escapes. Its named rules also make the code easier to read and change

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: This is a semantic problem not a syntax problem. The date has the correct format but February can not have 31 days. i would check this after parsing using function that knows the number of days in each month and handles leap years. this keeps the grammar simple and allows clearer error messages such as "February has only 28 or 29 days."

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: PEG tries alternatives in order and accepts the first match. Nh matches 1h so it never tries NhMm. The remaining 30m causes the full line match to fail so the result is nil even though the input is valid.
   Fix: Put NhMm before Nh so the longer format is tried first

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: In a PEG alternatives are tried in order. if the first one succeeds others are never tried. This makes parsing deterministic with at most one result.
   The disadvantages are:
   the order of alternatives matters
   some grammars are harder to write
   left recursion is not allowed
   it is harder to see exactly which language the grammar accepts because it describes how to parse not just which strings are valid

Sources and help used (if any): I used claude AI for help
