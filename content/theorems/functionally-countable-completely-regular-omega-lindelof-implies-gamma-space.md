---
name: The γ property from countable metrizable images
kind: implication
hypotheses: [functionally-countable, completely-regular, omega-lindelof]
conclusion: gamma-space
status: lean
lean: TopologyByExample.FunctionallyCountable.gamma
---
## Statement

Every [functionally countable](../properties/functionally-countable.md) [completely regular](../properties/completely-regular.md)
[ω-Lindelöf](../properties/omega-lindelof.md) space has the
[Gerlits–Nagy γ property](../properties/gamma-space.md).

## Proof

By the [projective criterion](gamma-separable-metrizable-images.md)
it suffices that each separable metrizable continuous image have the
γ property. Such an image is [countable](functionally-countable-metrizable-images.md),
and countable spaces have the γ property. Indeed, exhaust the space by
increasing finite sets and choose one member of the given ω-cover containing
each of these finite sets. Every point belongs to all sufficiently late
choices, and no proper member can recur infinitely often. $\blacksquare$
