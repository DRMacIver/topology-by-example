---
name: Almost discrete spaces are hereditarily collectionwise normal
kind: implication
hypotheses: [almost-discrete]
conclusion: hereditarily-collectionwise-normal
status: lean
lean: TopologyByExample.hereditaryCollectionwise_of_almostDiscrete
cross_ids:
  pi-base: [T000575]
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is
[hereditarily collectionwise normal](../properties/hereditarily-collectionwise-normal.md).

## Proof

Each subspace has at most one nonisolated point. In a discrete family of
closed subsets of the subspace, at most one member can fail to be open,
since it must contain that point and the members are pairwise disjoint.
Keep all open members unchanged and replace the exceptional member, if
present, by the complement of the union of the others. This is open since
a discrete family of closed sets has closed union, as can be checked on
neighbourhoods meeting at most one member. The expansion is disjoint.
$\blacksquare$
