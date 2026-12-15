---
name: Countably compact Hausdorff spaces are collectionwise Hausdorff
kind: implication
hypotheses: [countably-compact, t2]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.collectionwiseHausdorff_of_countablyCompact
cross_ids:
  pi-base: [T000921]
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Hausdorff](../properties/t2.md) space is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

A closed discrete subset has no accumulation point, so it is finite by
countable compactness. For each pair of distinct points of this subset
choose disjoint open neighbourhoods. At each point intersect the finitely
many neighbourhoods chosen for it. The resulting open neighbourhoods are
pairwise disjoint. $\blacksquare$
