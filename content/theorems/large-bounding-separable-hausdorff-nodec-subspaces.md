---
name: 'Subspaces of countable extent in separable Hausdorff nodec spaces'
kind: general
concerns:
  properties: [separable, t2, nodec, countable-extent, countable]
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.small
---
## Statement

Assume $\mathfrak b>\aleph_1$. In a separable Hausdorff
[nodec](../properties/nodec.md) space $X$, every subspace of
[countable extent](../properties/countable-extent.md) is countable.

## Proof

Every uncountable subspace contains an
[uncountable subset nowhere dense in $X$](large-bounding-uncountable-nowhere-dense.md).
All its subsets are nowhere dense and hence closed in $X$, so it
remains closed discrete in the subspace. $\blacksquare$
