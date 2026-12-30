---
name: Extremally disconnected Hausdorff spaces of countable fan tightness are submaximal
kind: implication
hypotheses: [extremally-disconnected, t2, countable-fan-tightness]
conclusion: submaximal
status: lean
lean: TopologyByExample.ExtremalFan.submaximal
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space with the [Hausdorff property](../properties/t2.md)
and [countable fan tightness](../properties/countable-fan-tightness.md)
is [submaximal](../properties/submaximal.md).

## Proof

The complement of any dense set is made up of nonisolated points.
[Every such set is closed](extremally-disconnected-fan-derivative.md),
so the dense set is open. $\blacksquare$
