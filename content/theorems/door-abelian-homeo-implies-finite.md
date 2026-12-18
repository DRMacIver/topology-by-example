---
name: 'Door spaces with abelian homeomorphism group are finite'
kind: implication
hypotheses: [door, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.DoorSpace.finite_of_abelian
---
## Statement

Every [door space](../properties/door.md) with [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) is finite.

## Proof

If the space were infinite it would contain an
[infinite set supporting all permutations](door-infinite-permutations.md).
Choose three distinct points $a,b,c$ in this set. The transpositions
$(a\,b)$ and $(b\,c)$ are homeomorphisms and do not commute. $\blacksquare$
