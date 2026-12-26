---
name: Borel’s conjecture and ω-Lindelöf Rothberger spaces
kind: implication
hypotheses: [completely-regular, omega-lindelof, rothberger]
conclusion: gamma-space
axioms: [borel-conjecture]
status: lean
lean: TopologyByExample.SelectionPrinciples.gamma_of_rothberger_borel
---
## Statement

Assume [Borel’s conjecture](../axioms/borel-conjecture.md).
Every [completely regular](../properties/completely-regular.md)
[ω-Lindelöf](../properties/omega-lindelof.md)
[Rothberger](../properties/rothberger.md) space has the
[Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

Every separable metrizable continuous image is
[countable](borel-conjecture-rothberger-images.md), hence
[strategically Rothberger](countable-implies-markov-rothberger.md).
Such images therefore have the [γ property](strategically-rothberger-implies-gamma-space.md).
The [projective criterion](gamma-separable-metrizable-images.md)
gives the γ property on the original space. $\blacksquare$
