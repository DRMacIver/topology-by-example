---
name: Pseudo-instability is not a local invariant
kind: general
concerns:
  properties: [compact, connected, metrizable, contractible, totally-path-disconnected]
  spaces: [pseudo-arc]
status: lean
lean: TopologyByExample.WeightedSubsetCone.locality_counterexample
---
## Statement

There are two contractible compact connected metric spaces and a
homeomorphism between open subsets of them taking a
[pseudo-unstable point](pseudo-unstable-point-criterion.md) to a point
that is not pseudo-unstable.

More generally, let $C$ be any nondegenerate compact connected metric
space in which every path is constant. For any $p\in C$, $m<0$ and
$0<t<1$, the [weighted subset cones](weighted-subset-cone.md) $X_0$
and $X_m$ give such an example at the points of height $t$ on their
spines.

## Proof

One may take the [pseudo-arc](../spaces/pseudo-arc/index.md), which is
[compact](../spaces/pseudo-arc/compact.md),
[connected](../spaces/pseudo-arc/connected.md),
[metrizable](../spaces/pseudo-arc/metrizable.md) and
[totally path disconnected](../spaces/pseudo-arc/totally-path-disconnected.md).

Both cones are [compact, metrizable and contractible](weighted-subset-cone.md),
hence [path connected](contractible-implies-path-connected.md).
The only support at nonpositive heights is $\{p\}$ by the
[admissibility condition](weighted-sets-closed.md). Thus $X_m$ is
obtained by adjoining the interval $[m,0]$ to $X_0$ at the lower end
of the spine. The parts of strictly positive height are identical open
subspaces in the coordinates of the cones.

In $X_0$ the point $\sigma(t)$ is pseudo-unstable by
[inserting a point in each support](weighted-subset-cone-insertion.md).
In $X_m$ the corresponding point is hit by
[every sufficiently small perturbation of the identity](weighted-subset-cone-stability.md).
This rules out pseudo-instability by the
[small connected family criterion](pseudo-unstable-point-criterion.md).
$\blacksquare$
