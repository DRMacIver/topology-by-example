---
name: "Countable extent in a σ-closed-discrete space"
kind: implication
hypotheses: [sigma-closed-discrete, countable-extent]
conclusion: countable
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.countable
---
## Statement

A [σ-closed-discrete](../properties/sigma-closed-discrete.md) space of
[countable extent](../properties/countable-extent.md)
is [countable](../properties/countable.md).

## Proof

Every closed discrete layer is countable by countable extent, and
there are only countably many layers. $\blacksquare$
