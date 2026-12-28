---
name: An isolated point in a submaximal space with a compact set of countable character
kind: implication
hypotheses: [submaximal, has-compact-set-of-countable-character]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.SubmaximalSpace.isolated_of_character
---
## Statement

Every [submaximal](../properties/submaximal.md) space with a
[nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

The whole space is an [open set meeting such a compact set](submaximal-compact-character-isolated.md).
$\blacksquare$
