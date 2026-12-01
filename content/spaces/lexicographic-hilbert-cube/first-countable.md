---
value: true
status: lean
lean: TopologyByExample.LexicographicHilbertCube.instFirstCountableTopology
---
## Proof

Fix a sequence $a$ and a countable dense subset $D$ of $[0,1]$. Consider sequences that agree with $a$ before some index $n$, take a value in $D$ at $n$, and are zero afterwards. This is a countable set. Given $y<a$, let $n$ be their first differing coordinate and choose $t\in D$ with $y_n<t<a_n$. The sequence with this prescribed prefix and coordinate lies strictly between $y$ and $a$. The same construction gives a sequence between $a$ and any $y>a$. Thus the chosen countable set is cofinal below $a$ and coinitial above $a$ wherever those sides are nonempty. Intervals and rays with endpoints in this set give a countable neighbourhood base at $a$. $\blacksquare$
