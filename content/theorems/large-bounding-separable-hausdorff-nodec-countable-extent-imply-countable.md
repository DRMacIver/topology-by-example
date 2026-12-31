---
name: 'If $\mathfrak b>\aleph_1$, separable Hausdorff nodec spaces of countable extent are countable'
kind: implication
hypotheses: [separable, t2, nodec, countable-extent]
conclusion: countable
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.countable
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [separable](../properties/separable.md)
[Hausdorff](../properties/t2.md) [nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) is
[countable](../properties/countable.md).

## Proof

Apply the [subspace theorem](large-bounding-separable-hausdorff-nodec-subspaces.md)
to the whole space. $\blacksquare$
