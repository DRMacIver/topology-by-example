---
name: "A regular Gδ-diagonal from the deleted square"
kind: implication
hypotheses: [urysohn, lindelof-deleted-square]
conclusion: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.of_deleted
---
## Statement

A [Urysohn](../properties/urysohn.md) space with [Lindelöf deleted square](../properties/lindelof-deleted-square.md) has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md).

## Proof

Cover the deleted square by open rectangles $U\times V$ with
$\overline U$ and $\overline V$ disjoint. Select countably many of
these rectangles covering the deleted square. For each take the
complement of its closure in the square. This open set contains the
diagonal, and its closure misses the original rectangle. Hence the
closures intersect precisely in the diagonal. $\blacksquare$
