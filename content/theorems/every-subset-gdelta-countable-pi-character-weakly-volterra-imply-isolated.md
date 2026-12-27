---
name: "Isolated points in weakly Volterra Q-spaces"
kind: implication
hypotheses: [countable-pi-character, every-subset-gdelta, weakly-volterra]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.EverySubsetGDelta.isolated
---
## Statement

A [weakly Volterra](../properties/weakly-volterra.md)
[Q-space](../properties/every-subset-gdelta.md)
of [countable $\pi$-character](../properties/countable-pi-character.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

Without isolated points the space would be
[resolvable](countable-pi-character-crowded-implies-resolvable.md),
contrary to [irresolvability](every-subset-gdelta-weakly-volterra-imply-irresolvable.md). $\blacksquare$
