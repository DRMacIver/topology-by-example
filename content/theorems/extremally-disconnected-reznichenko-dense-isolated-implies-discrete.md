---
name: Extremally disconnected Reznichenko spaces with dense isolated points are discrete
kind: implication
hypotheses: [extremally-disconnected, reznichenko, dense-isolated-points]
conclusion: discrete
status: lean
lean: TopologyByExample.ExtremalFan.discrete
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
space with the [Reznichenko property](../properties/reznichenko.md)
and [dense isolated points](../properties/dense-isolated-points.md)
is [discrete](../properties/discrete.md).

## Proof

The set of isolated points is [closed](extremally-disconnected-reznichenko-isolated.md)
and dense, hence is the whole space. $\blacksquare$
