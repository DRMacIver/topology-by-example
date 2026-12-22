---
name: Artinian spaces of finite Cantor–Bendixson rank are finite
kind: implication
hypotheses: [artinian, finite-cantor-bendixson-rank]
conclusion: finite
status: lean
lean: TopologyByExample.ArtinianSpace.finite_of_finiteRank
---
## Statement

Every [Artinian](../properties/artinian.md) space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is finite.

## Proof

Each subspace has a
[finite dense subset](artinian-subsets-have-finite-cofinal-sets.md),
which contains every isolated point of that subspace. Thus each step
of the Cantor–Bendixson process removes only finitely many points. If
finitely many steps leave the empty set, the original space was finite.
$\blacksquare$
