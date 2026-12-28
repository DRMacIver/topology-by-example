---
name: Local $\pi$-bases in almost P-spaces with a σ-locally finite $\pi$-base
kind: implication
hypotheses: [almost-p-space, sigma-locally-finite-pi-base]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.AlmostPSpace.countablePiCharacter_of_piBase
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

By the [saturation criterion](almost-p-space-sigma-locally-finite-pi-base-criterion.md),
the intersection of all open neighbourhoods of $x$ has nonempty interior.
This interior gives a one-element local $\pi$-base. $\blacksquare$
