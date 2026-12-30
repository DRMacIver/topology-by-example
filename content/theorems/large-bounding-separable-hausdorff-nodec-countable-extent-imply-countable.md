---
name: 'The countable extent bound for separable Hausdorff nodec spaces'
kind: implication
hypotheses: [separable, t2, nodec, countable-extent]
conclusion: countable
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.countable
---
## Statement

If $\mathfrak b>\aleph_1$, every separable Hausdorff nodec
space of countable extent is countable.

## Proof

Apply the [subspace theorem](large-bounding-separable-hausdorff-nodec-subspaces.md)
to the whole space. $\blacksquare$
