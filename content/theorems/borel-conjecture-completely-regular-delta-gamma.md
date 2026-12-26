---
name: Borel’s conjecture and completely regular δ-spaces
kind: implication
hypotheses: [completely-regular, delta-space]
conclusion: gamma-space
axioms: [borel-conjecture]
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.gamma_of_borel
---
## Statement

Assume [Borel’s conjecture](../axioms/borel-conjecture.md).
Every [completely regular](../properties/completely-regular.md) space with
the [Gerlits–Nagy δ property](../properties/delta-space.md) has the
[Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

The δ property gives [ω-Lindelöfness](gerlits-nagy-delta-omega-lindelof.md).
Each separable metrizable continuous image is
[countable](borel-conjecture-delta-images.md), hence has the γ property.
Indeed, exhaust such an image by finite sets and choose a member of a given
$\omega$-cover containing each successive finite set. Each point belongs to
all late choices, and no proper member can occur infinitely often.
Apply the [criterion by separable metrizable images](gamma-separable-metrizable-images.md). $\blacksquare$
