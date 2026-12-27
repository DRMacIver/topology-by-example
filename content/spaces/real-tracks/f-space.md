---
value: true
status: lean
lean: TopologyByExample.RealTracks.fSpace
---
Let $U,V$ be disjoint cozero sets. Their closures cannot meet at
a root, since the roots are isolated. If a vertex $v_{t,b}$ lies
in both closures, take any open neighbourhood $W$ of $b$ in $B$.
The vertices $v_{t,c}$ for $c\in W$ together with their roots form
an open neighbourhood of $v_{t,b}$ meeting both $U$ and $V$.
A vertex and its root have the same membership in each cozero set,
by the
[description of continuous real functions](results/functions.md).
So the vertices over $W$ already meet both sets.

Consequently $b$ belongs to the closures of the two traces on track
$t$. But these traces are disjoint open sets, whose closures are
disjoint because $B$ is
[extremally disconnected](../single-ultrafilter/extremally-disconnected.md).
$\blacksquare$
