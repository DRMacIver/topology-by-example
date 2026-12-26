---
value: true
status: lean
lean: TopologyByExample.IntervalTracks.fSpace
---
For any cozero set, a link and its endpoints have the same membership,
by the [description of continuous functions](results/functions.md).
Let $U,V$ be disjoint cozero sets. Their closures cannot meet at an
isolated link, or at a root, whose least neighbourhood consists of
the root and the links with that endpoint.

If $v_{t,b}$ were in both closures, every open neighbourhood of $b$ in
$B$ would meet the traces of both sets on track $t$. Indeed, adjoining
the corresponding links to the vertices over that neighbourhood gives
an open neighbourhood of $v_{t,b}$. A link in $U$ or $V$ can be
replaced by its vertex. But the two traces are disjoint open sets
in the [extremally disconnected space $B$](../single-ultrafilter/extremally-disconnected.md),
so their closures are disjoint.
$\blacksquare$
