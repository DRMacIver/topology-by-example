---
name: "Regular Gδ-diagonals from coarser metrics"
kind: implication
hypotheses: [submetrizable]
conclusion: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.of_submetrizable
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md).

## Proof

For a compatible metric on the coarser topology use the sets of pairs
at distance less than $1/n$, $n\geq 1$. They are open in the original
square and their closures lie in the corresponding sets of pairs at
distance at most $1/n$. $\blacksquare$
