---
name: Covering a cut-point space by paths to a dense set
kind: general
concerns:
  properties: [cut-point-space, path-connected, separable]
status: lean
lean: TopologyByExample.CutPointSpace.exists_path_cover
---
## Statement

In a [path connected](../properties/path-connected.md)
[cut-point space](../properties/cut-point-space.md) $X$ with a dense
set $D$, there are paths from a common starting point to the points
of $D$, one for each point, whose ranges cover $X$.

## Proof

Choose any starting point and one path to each point of $D$. The
union of their ranges is connected since the ranges are connected
and have a common point. It contains $D$, so its closure is $X$.
By the [interior of closure property](cut-point-interior-closure.md)
it already contains all of $X$. $\blacksquare$
