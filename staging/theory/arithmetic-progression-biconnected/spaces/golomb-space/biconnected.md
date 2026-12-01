---
value: false
status: lean
lean: TopologyByExample.GolombSpace.not_biconnected
---
For each positive integer $n$, put the integers from $n^2$ up to but excluding
$n^2+n$ in $A$, and put the remaining integers below $(n+1)^2$ in $B$.
These sets partition the positive integers.

Both sets meet every residue class. Indeed, given positive $a,b$, take a
multiple $n$ of $a$ with $n>b$. Then $n^2+b$ belongs to $A$ and $n^2+n+b$
belongs to $B$, and both are congruent to $b$ modulo $a$. Hence each set is
[connected](results/sets-meeting-all-progressions.md), and each contains both an odd
and an even integer. This partition rules out biconnectedness. $\blacksquare$
