---
name: "Countable spread in a σ-discrete space"
kind: implication
hypotheses: [sigma-discrete, countable-spread]
conclusion: countable
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countable
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space of
[countable spread](../properties/countable-spread.md)
is [countable](../properties/countable.md).

## Proof

Every discrete layer is countable by countable spread, and there
are only countably many layers. $\blacksquare$
