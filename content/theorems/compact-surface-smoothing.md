---
name: A differentiable structure on a compact topological surface
kind: general
concerns: {properties: [compact, t2, locally-n-euclidean, topological-manifold]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.differentiable_surface
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space in which each point
has a neighbourhood homeomorphic to an open subset of the plane.
Then $X$ admits a real $C^2$ manifold structure without boundary
inducing its given topology.

## Proof

About each $x\in X$ choose an open embedding
$e_x\colon\mathbb C\to X$ taking zero to $x$. To do this, choose
a small open disc in the target of a chart centred at the image of
$x$, and map the plane homeomorphically onto that disc by a radial
map before applying the inverse chart.

Write $B$ for the open unit disc. The sets $e_x(B)$ cover $X$,
so finitely many suffice. Starting with the empty set, adjoin the
corresponding compact discs $e_x(\overline B)$ one at a time.
After each step the union remains compact and has a neighbourhood
with an atlas of plane charts having $C^2$ changes of coordinates,
by [extension across a disc](surface-atlas-across-disc.md).
The last atlas covers $X$ and gives the required manifold
structure. $\blacksquare$
