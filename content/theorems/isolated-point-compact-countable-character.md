---
name: An isolated point gives a compact set of countable character
kind: implication
hypotheses: [has-isolated-point]
conclusion: has-compact-set-of-countable-character
status: lean
lean: TopologyByExample.HasCompactSetOfCountableCharacter.of_isolated
---
## Statement

A space with an [isolated point](../properties/has-isolated-point.md)
has a [nonempty compact set of countable character](../properties/has-compact-set-of-countable-character.md).

## Proof

The singleton is nonempty, compact and open. The family consisting of
this singleton alone gives an outer base. $\blacksquare$
