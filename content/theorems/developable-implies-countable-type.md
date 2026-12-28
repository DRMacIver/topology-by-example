---
name: 'Developable spaces are of countable type'
kind: implication
hypotheses: [developable]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_developable
---
## Statement

Every [developable](../properties/developable.md) space is
[of countable type](../properties/countable-type.md).

## Proof

The whole space is a developable neighbourhood of each of its points.
Every compact set thus [has countable character](locally-developable-compact-character.md)
and can serve as its own compact enlargement. $\blacksquare$
