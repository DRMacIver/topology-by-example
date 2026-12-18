---
value: true
status: lean
lean: TopologyByExample.BranchTip.frechet
---
Suppose $x\in\overline S$. If $S$ contains a point above or equal
to $x$, the constant sequence at that point converges to $x$.
Otherwise $S$ consists of words and cannot be covered by finitely
many branches. Indeed, the union of the upper set of $x$ with the
complement of such a cover would be an open neighbourhood of $x$
missing $S$.

Starting with the empty word, construct an infinite binary sequence
$a$ such that above each initial segment of $a$ there are words
of $S$ that cannot collectively be covered by finitely many branches.
At each step at least one of the two longer prefixes has this property,
since the current prefix itself can be covered by one branch.

For each $n$, choose a word of $S$ extending the first $n$ bits of
$a$ but outside $L_a$. The resulting sequence misses $L_a$ and
eventually avoids every other branch, since each other infinite
sequence differs from $a$ at some bit. Hence it is eventually in
every nonempty open set and in particular converges to $x$.
$\blacksquare$
