---
value: false
status: lean
lean: TopologyByExample.Develop.doubled
---
Suppose $B_n$ were symmetric balls testing openness. Write $A_n$
for the real coordinates at which the $n$th ball about the lower
copy misses the upper line. Since the lower line is open, these sets
cover $\mathbb R$.

For any closed $C\subseteq A_n$ in the ordinary real line, its lower
copy is closed in the doubled line. At an upper point the $n$th ball
misses that copy by symmetry. A point with coordinate outside $C$
has an open neighbourhood missing the copy by continuity of projection.
Thus the complement passes the ball test.

If $x\in A_n$ were a limit of a sequence in $A_n\setminus\{x\}$,
the sequence together with $x$ would be such a closed $C$. Yet its
lower copy accumulates at the upper copy of $x$, a contradiction.
Thus every $A_n$ is discrete, hence countable, and their union cannot
cover the line. $\blacksquare$
