---
name: Collectionwise Hausdorffness, fixed points and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, fixed-point-property]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.cwh_fixed
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ has the [fixed point property](../properties/fixed-point-property.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed point property gives a
[closed specialisation of every point](fixed-point-property-closed-specialization.md).

Adjoin a closed point to a closed discrete set missing it. The
union is closed discrete. Expand its points to pairwise disjoint
open sets and take the union of the opens belonging to the original
set to separate it from the added point.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
