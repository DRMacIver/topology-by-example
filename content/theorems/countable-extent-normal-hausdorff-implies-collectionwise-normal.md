---
name: Normal Hausdorff spaces of countable extent are collectionwise normal
kind: implication
hypotheses: [countable-extent, normal-hausdorff]
conclusion: collectionwise-normal
status: lean
lean: TopologyByExample.collectionwiseNormal_of_countableExtent
cross_ids:
  pi-base: [T000662]
---
## Statement

Every [normal Hausdorff](../properties/normal-hausdorff.md) space of
[countable extent](../properties/countable-extent.md) is
[collectionwise normal](../properties/collectionwise-normal.md).

## Proof

Given a discrete family of closed sets, select one point from each nonempty
member. The selected points are distinct and form a closed discrete set.
Indeed, each point of the space has a neighbourhood containing at most one
selected point, which can be deleted if necessary since singletons are closed.
Countable extent therefore leaves only countably many nonempty members.
The [countable family argument](countable-spread-normal-implies-collectionwise-normal.md)
now gives disjoint open expansions by normality. Empty members can be left
empty. $\blacksquare$
