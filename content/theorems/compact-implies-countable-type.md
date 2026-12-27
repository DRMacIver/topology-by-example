---
name: Compact spaces are of countable type
kind: implication
hypotheses: [compact]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_compact
---
## Statement

Every [compact](../properties/compact.md) space is
[of countable type](../properties/countable-type.md).

## Proof

Every compact set lies in the whole space, which is compact
and has just one open neighbourhood. $\blacksquare$
