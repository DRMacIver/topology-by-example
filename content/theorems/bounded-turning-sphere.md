---
name: 'Bounded turning of the unit sphere'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.isBoundedTurning_unitSphere
---
## Statement

The unit sphere in any real normed space of dimension at least two has
[bounded turning](bounded-turning-local.md).

## Proof

If $d(x,y)\ge 1$ take the whole sphere, of diameter two. It is connected
since the punctured space is path connected and radial projection maps it
onto the sphere. To join two nonzero vectors, one can use two segments
through a third vector outside the lines they span separately.

If $d(x,y)<1$, the segment from $x$ to $y$ misses zero. Each point $z$ on it
is at distance at most $d(x,y)$ from $x$. Its radial projection moves
it by $|1-\lVert z\rVert|\le d(z,x)$. Thus the projected segment lies in
the closed ball of radius $2d(x,y)$ about $x$ and has diameter at most $4d(x,y)$. $\blacksquare$
