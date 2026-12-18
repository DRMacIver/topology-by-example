---
value: true
status: lean
lean: instance
---
Take the [open set](locally-connected.md) $V$ constructed about $x$
inside an arbitrary open neighbourhood. Let $E$ be the union of the
blocks meeting $V$. If $B(y,b)$ misses $V$, at most one of its children
can lie in $E$. Indeed, such a child could only be in a block meeting
$V$ as its parent. Since this parent is outside $V$, that block must
contain $x$ as a child, so the parent is uniquely determined.

Every block meeting the complement of $E$ therefore has all but at
most one of its children in the complement. This makes $E$ closed.
If $y\notin V$, at least one of its two downward blocks misses $V$,
since $x$ cannot be a child in both. Every neighbourhood of $y$ meets
that block in infinitely many children and thus meets the complement
of $E$. Hence $\operatorname{int}\overline V\subseteq
\operatorname{int}E\subseteq V$, proving regular openness. $\blacksquare$
