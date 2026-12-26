---
name: 'Locally second countable spaces are of countable type'
kind: implication
hypotheses: [locally-second-countable]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_locallySecondCountable
---
## Statement

Every [locally second countable](../properties/locally-second-countable.md)
space is [of countable type](../properties/countable-type.md).

## Proof

Each compact set [has countable character](locally-second-countable-compact-character.md)
and so can serve as its own compact enlargement. $\blacksquare$
