---
name: 'Metrizability with an isolated complement'
kind: general
concerns:
  properties: [locally-countable, first-countable, regular, t0, collectionwise-hausdorff, metrizable]
status: lean
lean: TopologyByExample.LadderSystems.collectionwiseHausdorff_iff_metric
---
## Statement

Let $X$ be first countable, locally countable, regular and $T_0$.
Suppose $D$ is closed and discrete and each point of $X\setminus D$
is isolated in $X$. Then $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
if and only if it is metrizable.

## Proof

*Metrizability gives collectionwise Hausdorffness.* Metric spaces are
[monotonically normal](metrizable-implies-monotonically-normal.md),
hence [hereditarily collectionwise normal](monotonically-normal-implies-hereditarily-collectionwise-normal.md).
They are therefore [collectionwise normal](hereditarily-collectionwise-normal-implies-collectionwise-normal.md)
and so [collectionwise Hausdorff](collectionwise-normal-implies-collectionwise-hausdorff.md).

*Collectionwise Hausdorffness gives metrizability.* Expand the points
of $D$ to pairwise disjoint open neighbourhoods. Within each
neighbourhood take a countable open local basis at its designated
point. The union of these bases and the singletons of points outside
$D$ is a point-countable basis, since any point belongs to at most
one expanded neighbourhood. This [gives meta-Lindelöfness](point-countable-base-implies-meta-lindelof.md)
and hence a [$\sigma$-locally finite basis](locally-countable-first-countable-meta-lindelof-implies-sigma-locally-finite-base.md).
Apply the [metrization theorem](regular-t0-sigma-locally-finite-base-implies-metrizable.md). $\blacksquare$
