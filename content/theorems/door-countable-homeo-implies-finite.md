---
name: 'Door spaces with countable homeomorphism group are finite'
kind: implication
hypotheses: [door, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.DoorSpace.finite_of_countable
---
## Statement

Every [door space](../properties/door.md) with [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is finite.

## Proof

If the space were infinite it would contain an
[infinite set supporting all permutations](door-infinite-permutations.md).
Choose countably many disjoint pairs in this set. For each collection
of these pairs, transpose the two points of every chosen pair and fix
all other points. This gives uncountably many distinct homeomorphisms. $\blacksquare$
