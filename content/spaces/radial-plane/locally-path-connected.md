---
value: true
status: lean
lean: TopologyByExample.RadialPlane.locallyPathConnectedSpace
---
Let $U$ be open and $x \in U$, and let $C$ be the set of points joined to $x$ by a path in $U$. It
is path connected and contains $x$; we show that it is open. Let $y \in C$ and let $L$ be a line
through $y$. Since $U$ is open, $U \cap L$ contains an open segment of $L$ about $y$; each point of
that segment is joined to $y$ by a sub-segment, which is a path in $U$ since lines
[are continuous](results/lines-continuous.md). So $C \cap L$ contains a segment about each of its
points, that is, it is open in $L$, and $C$ is open. $\blacksquare$
