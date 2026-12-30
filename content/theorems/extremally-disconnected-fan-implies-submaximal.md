---
name: Dense subsets are open under extremal disconnectedness and fan tightness at countable closed pseudocharacter
kind: implication
hypotheses: [extremally-disconnected, countable-closed-pseudocharacter, countable-fan-tightness]
conclusion: submaximal
status: lean
lean: TopologyByExample.ExtremalFan.submaximal
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
and [countable fan tightness](../properties/countable-fan-tightness.md)
is [submaximal](../properties/submaximal.md).

## Proof

The complement of any dense set is made up of nonisolated points.
[Every such set is closed](extremally-disconnected-fan-derivative.md),
so the dense set is open. $\blacksquare$
