---
name: Countable $\pi$-character from isolated points in ccc neighbourhoods
kind: implication
hypotheses: [dense-isolated-points, locally-ccc]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.DenseIsolatedPoints.countablePiCharacter_of_locallyCCC
---
## Statement

A [locally ccc](../properties/locally-ccc.md) space with
[dense isolated points](../properties/dense-isolated-points.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Fix $x$ and take a neighbourhood $S$ of $x$ satisfying the countable
chain condition. There are at most countably many open singletons of
the ambient space contained in $S$, since they are pairwise disjoint
and relatively open in $S$. Every open neighbourhood of $x$ meets
$\operatorname{int} S$ in a nonempty open set and therefore contains
one of these singletons. They form a local $\pi$-base at $x$.
$\blacksquare$
