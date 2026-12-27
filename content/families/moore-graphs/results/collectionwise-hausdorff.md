---
name: 'Collectionwise Hausdorffness and metrizability'
order: 17
status: lean
lean: TopologyByExample.MooreGraphs.Data.collectionwiseHausdorff_iff_metrizable
---
## Statement

The space $X(A)$ is [collectionwise Hausdorff](../../../properties/collectionwise-hausdorff.md)
if and only if it is metrizable.

## Proof

*Sufficiency.* [Cutoffs separating all vertices](metrizability.md)
also separate the vertices of each closed discrete set. Use the
[expansion criterion](expansions.md).

*Necessity.* The [closed](vertices.md)
[discrete](discrete-vertices.md) set of all vertices has a
disjoint expansion. The [expansion criterion](expansions.md)
gives the cutoff required for [metrizability](metrizability.md). $\blacksquare$
