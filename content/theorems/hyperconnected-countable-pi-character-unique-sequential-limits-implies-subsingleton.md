---
name: Unique sequential limits in hyperconnected spaces of countable π-character
kind: implication
hypotheses: [hyperconnected, countable-pi-character, unique-sequential-limits]
conclusion: subsingleton
status: lean
lean: TopologyByExample.CountablePiCharacter.subsingleton_of_preirreducible_uniqueLimits
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
has [at most one point](../properties/subsingleton.md).

## Proof

For any two points,
[one sequence converges to both](hyperconnected-countable-pi-character-common-limits.md).
Uniqueness of the limit makes the points equal. $\blacksquare$
