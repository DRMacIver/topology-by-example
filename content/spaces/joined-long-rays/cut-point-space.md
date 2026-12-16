---
value: true
status: lean
lean: TopologyByExample.JoinedLongRays.cutPointSpace
---
Each ray is [path connected](../open-long-ray/path-connected.md) and
has the junction in its closure. Adjoining the junction to each ray
therefore gives two connected subspaces with a common point, so their
union is connected.

Removing the junction separates the two open rays. Removing a point $x$
on one ray leaves the nonempty initial segment below $x$ on one side.
On the other side are the tail above $x$, the junction and the other ray.
These two disjoint nonempty sets are open, so $x$ is a cut point too.
$\blacksquare$
