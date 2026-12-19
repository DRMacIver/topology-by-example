---
name: Collectionwise Hausdorffness and the fixed point property in the torsion criterion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, fixed-point-property]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.cwh_fixed
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ has the
[fixed point property](../properties/fixed-point-property.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

The fixed point property ensures that
[every point specialises to a closed point](fixed-point-property-closed-specialization.md).

Adjoin a closed point to a closed discrete set missing it. The
result is still closed discrete. Expand its points to pairwise
disjoint open sets and unite all those belonging to the original
set to separate it from the added point.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [compact simplex closure criterion](aspherical-compact-simplex-closures-torsion.md). $\blacksquare$
