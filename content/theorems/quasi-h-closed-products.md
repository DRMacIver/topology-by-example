---
name: Arbitrary products of quasi-H-closed spaces
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.pi
---
## Statement

Any product of [quasi-H-closed](../properties/quasi-h-closed.md) spaces is quasi-H-closed.

## Proof

Let $\mathcal F$ be an ultrafilter on $\prod_{i\in I}X_i$.
For each coordinate $i$, choose a [$\theta$-limit](quasi-h-closed-ultrafilters.md)
$x_i$ of the image ultrafilter under the projection onto $X_i$.

Every open neighbourhood of $x=(x_i)$ contains a basic open box about $x$.
For each of its finitely many restricted coordinates, the inverse image of the closure
of the coordinate neighbourhood belongs to $\mathcal F$.
Their intersection is the closure of the box, since each basic neighbourhood of a point
of this intersection meets the box by a finite choice of coordinates.
Thus $x$ is a $\theta$-limit of $\mathcal F$.
Apply the [ultrafilter criterion](quasi-h-closed-ultrafilters.md). $\blacksquare$
