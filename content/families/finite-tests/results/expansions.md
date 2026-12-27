---
name: 'Simultaneous separation and covering properties'
order: 5
status: lean
lean: TopologyByExample.FiniteTests.Data.covering_criteria
---
## Statement

A single assignment separating every distinct pair of tips is
equivalent to each of [ultraparacompactness](../../../properties/ultraparacompact.md),
[paracompactness](../../../properties/paracompact.md),
[collectionwise normality](../../../properties/collectionwise-normal.md)
and [collectionwise Hausdorffness](../../../properties/collectionwise-hausdorff.md).

## Proof

*Sufficiency.* Given an open cover, choose a basic neighbourhood
of each tip refining the cover there. Enlarge its test set to
include the assigned finite set. The neighbourhoods shrink and
become pairwise disjoint by the [conflict test](conflicts.md).
Add the uncovered records as singletons. This gives a disjoint
open refinement, hence ultraparacompactness and paracompactness.
Paracompact Hausdorff spaces are collectionwise normal and
therefore collectionwise Hausdorff.

*Necessity.* Collectionwise Hausdorffness provides pairwise
disjoint open neighbourhoods of the [tips](tips.md). Shrink to
basic neighbourhoods. Their test sets give the required assignment. $\blacksquare$
