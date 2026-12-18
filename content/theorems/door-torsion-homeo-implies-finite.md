---
name: 'Door spaces with torsion homeomorphism group are finite'
kind: implication
hypotheses: [door, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.DoorSpace.finite_of_torsion
---
## Statement

Every [door space](../properties/door.md) with [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md) is finite.

## Proof

If the space were infinite it would contain an
[infinite set supporting all permutations](door-infinite-permutations.md).
Choose distinct points $x_n$ in this set indexed by $n\in\mathbb Z$.
The permutation sending each $x_n$ to $x_{n+1}$ and fixing all other
points is a homeomorphism of infinite order. $\blacksquare$
