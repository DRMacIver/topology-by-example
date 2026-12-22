---
name: Collectionwise Hausdorffness, countable dimension and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, t0, countably-metacompact, countable-dimensional]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.cwh_layers
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ is [$T_0$](../properties/t0.md),
[countably metacompact](../properties/countably-metacompact.md)
and [countable-dimensional](../properties/countable-dimensional.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Countable dimension bounds the size of specialisation chains by
countability. With countably compact point closures this supplies
[closed specialisations](t0-countably-metacompact-countable-dimensional-closed-point.md)
for all points.

Adjoin a closed point to a closed discrete set missing it. The
union is closed discrete. Expand its points to pairwise disjoint
open sets and take the union of the opens belonging to the original
set to separate it from the added point.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
