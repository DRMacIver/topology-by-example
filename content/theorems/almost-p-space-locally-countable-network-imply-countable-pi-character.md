---
name: Local countable networks and $\pi$-character in almost P-spaces
kind: implication
hypotheses: [almost-p-space, locally-countable-network]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.AlmostPSpace.countablePiCharacter_of_localNetwork
---
## Statement

Every [almost P-space](../properties/almost-p-space.md) that
[locally has a countable network](../properties/locally-countable-network.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

At each $x$ the saturation of $\{x\}$ has
[nonempty interior](almost-p-space-locally-countable-network-saturations.md).
That interior alone forms a local $\pi$-base since it is contained in
every neighbourhood of $x$. $\blacksquare$
