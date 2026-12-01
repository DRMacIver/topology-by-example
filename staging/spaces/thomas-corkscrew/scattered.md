---
value: true
status: lean
lean: TopologyByExample.ThomasCorkscrew.scatteredSpace
---
The [closed quadrants](results/closed-plank.md) are
[scattered](../thomas-plank/scattered.md). A finite union of closed
scattered subspaces is scattered. Indeed, for a nonempty subset lying
in the first piece use scatteredness there; otherwise its intersection
with the open complement of that piece has an isolated point by induction.

For an ordinary point in $P_n$, every representative lies in the three
quadrants with indices $n-1,n,n+1$. Before gluing their union is open.
Since the [quotient map is closed](regular.md), the complement of the
image of the complement of this union is an open neighbourhood of the
point. It lies in the union of the three closed quadrants. Thus a subset
meeting an ordinary quadrant has a nonempty relatively open scattered
part and has an isolated point. Each end is closed, since its preimage
before gluing is a closed singleton. The two-point subspace of ends is
therefore discrete. $\blacksquare$
