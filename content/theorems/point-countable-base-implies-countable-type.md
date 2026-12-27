---
name: "Point-countable bases give countable type"
kind: implication
hypotheses: [point-countable-base]
conclusion: countable-type
status: lean
lean: TopologyByExample.HasPointCountableBase.countableType
---
## Statement

Every space with a [point-countable base](../properties/point-countable-base.md)
is [of countable type](../properties/countable-type.md).

## Proof

Each compact subset [already has countable character](point-countable-base-compact-outer-character.md).
It can serve as its own compact enlargement. $\blacksquare$
