---
name: First countable σ-discrete spaces are of countable type
kind: implication
hypotheses: [first-countable, sigma-discrete]
conclusion: countable-type
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.countableType
---
## Statement

Every [first countable](../properties/first-countable.md),
[σ-discrete](../properties/sigma-discrete.md) space is of
[countable type](../properties/countable-type.md).

## Proof

Each compact subset [has countable character](first-countable-sigma-discrete-compact-outer-character.md)
and so serves as its own compact enlargement. $\blacksquare$
