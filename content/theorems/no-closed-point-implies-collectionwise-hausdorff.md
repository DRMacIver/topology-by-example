---
name: Spaces without closed points are collectionwise Hausdorff
kind: implication
hypotheses: [~has-closed-point]
conclusion: collectionwise-hausdorff
status: lean
lean: TopologyByExample.collectionwiseHausdorff_of_no_closed_point
cross_ids:
  pi-base: [T000922]
---
## Statement

A space without a [closed point](../properties/has-closed-point.md) is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Each point of a closed discrete subspace is closed in the subspace and
therefore in the whole space. Thus the only closed discrete subset is
empty, and the empty family supplies the required neighbourhoods. $\blacksquare$
