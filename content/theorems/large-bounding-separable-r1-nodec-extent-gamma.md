---
name: 'The γ property for separable R₁ nodec spaces of countable extent'
kind: implication
hypotheses: [separable, r1, nodec, countable-extent]
conclusion: gamma-space
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.gamma
---
## Statement

Assume $\mathfrak b>\aleph_1$. Every separable $R_1$ nodec space
of countable extent is a [$\gamma$-space](../properties/gamma-space.md).

## Proof

Use the [selection theorem](large-bounding-separable-nodec-selection.md)
in the $R_1$ case, covering increasing finite lists of classes. $\blacksquare$
