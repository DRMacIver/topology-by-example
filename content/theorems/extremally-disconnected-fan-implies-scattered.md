---
name: Extremally disconnected Hausdorff spaces of countable fan tightness are scattered
kind: implication
hypotheses: [extremally-disconnected, t2, countable-fan-tightness]
conclusion: scattered
status: lean
lean: TopologyByExample.ExtremalFan.scattered
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space with the [Hausdorff property](../properties/t2.md)
and [countable fan tightness](../properties/countable-fan-tightness.md)
is [scattered](../properties/scattered.md).

## Proof

A nonempty subset either contains an isolated point of the whole
space or lies in the [closed discrete set of nonisolated points](extremally-disconnected-fan-derivative.md).
In either case it has a relatively isolated point. $\blacksquare$
