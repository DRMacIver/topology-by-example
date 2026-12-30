---
name: Extremal disconnectedness and fan tightness force scattering at countable closed pseudocharacter
kind: implication
hypotheses: [extremally-disconnected, countable-fan-tightness, countable-closed-pseudocharacter]
conclusion: scattered
status: lean
lean: TopologyByExample.ExtremalFan.scattered
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
and [countable fan tightness](../properties/countable-fan-tightness.md)
is [scattered](../properties/scattered.md).

## Proof

A nonempty subset either contains an isolated point of the whole
space or lies in the [closed discrete set of nonisolated points](extremally-disconnected-fan-derivative.md).
In either case it has a relatively isolated point. $\blacksquare$
