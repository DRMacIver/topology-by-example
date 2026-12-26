---
name: 'Countable $\pi$-character from the local chain condition'
kind: implication
hypotheses: [locally-ccc, sigma-locally-finite-pi-base]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.countablePiCharacter
---
## Statement

A [locally ccc](../properties/locally-ccc.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Take an [open neighbourhood $U$ with a countable $\pi$-base](locally-ccc-sigma-locally-finite-pi-base-open-neighbourhoods.md)
at a given point. Its $\pi$-base members are open in the ambient space, and each
open neighbourhood of the point contains one of them because its intersection
with $U$ does. $\blacksquare$
