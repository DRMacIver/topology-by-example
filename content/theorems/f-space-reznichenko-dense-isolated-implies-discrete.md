---
name: Reznichenko F-spaces with dense isolated points are discrete
kind: implication
hypotheses: [f-space, reznichenko, dense-isolated-points]
conclusion: discrete
status: lean
lean: TopologyByExample.ExtremalFan.discrete
---
## Statement

An [F-space](../properties/f-space.md)
with the [Reznichenko property](../properties/reznichenko.md)
and [dense isolated points](../properties/dense-isolated-points.md)
is [discrete](../properties/discrete.md).

## Proof

The set of isolated points is [closed](f-space-reznichenko-isolated.md)
and dense, hence is the whole space. $\blacksquare$
