---
name: 'Strategically $k$-Menger spaces of countable closed pseudocharacter satisfy the full transversal dichotomy'
kind: implication
hypotheses: [countable-closed-pseudocharacter, strategically-k-menger]
conclusion: full-transversal-dichotomy
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.transversal
lean_proof: "(TopologyByExample.CountableClosedPseudocharacter.transversal h1 h2).1"
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
space of [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

The [game](transversal-game-subspaces.md) provides a family of
subspaces covering convergence on countable sets. Each is
[first countable](transversal-relative-bases.md). It therefore has
[countable $cs^*$-character](transversal-network-tests.md), since a
countable local base at a point works as the network there. First
countability [passes to subspaces](subspace-first-countable.md), so the [network criterion](transversal-network-tests.md)
gives the full dichotomy on each member of the family. Apply the
[subspace test](transversal-full-subspaces.md). $\blacksquare$
