---
name: 'If $\mathfrak b>\aleph_1$, separable R₁ nodec spaces of countable extent are $\gamma$-spaces'
kind: implication
hypotheses: [separable, r1, nodec, countable-extent]
conclusion: gamma-space
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.gamma
---
## Statement

Assume [$\mathfrak b>\aleph_1$](../axioms/bounding-number-aleph-one.md).
Every [separable](../properties/separable.md) [$R_1$](../properties/r1.md)
[nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md)
is a [$\gamma$-space](../properties/gamma-space.md).

## Proof

Use the [selection theorem](large-bounding-separable-nodec-selection.md)
in the $R_1$ case, covering increasing finite lists of classes. $\blacksquare$
