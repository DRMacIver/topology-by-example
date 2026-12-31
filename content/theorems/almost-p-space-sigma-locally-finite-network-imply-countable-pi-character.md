---
name: 'Local $\pi$-bases in almost P-spaces with a σ-locally finite network'
kind: implication
hypotheses: [sigma-locally-finite-network, almost-p-space]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.AlmostPSpace.countablePiCharacter_of_sigmaNetwork
---
## Statement

An [almost P-space](../properties/almost-p-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

For each $x$, the intersection of all its open neighbourhoods has
[nonempty interior](almost-p-space-sigma-locally-finite-network-criterion.md).
This interior alone forms a local $\pi$-base at $x$. $\blacksquare$
