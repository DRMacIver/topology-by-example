---
name: Regular $G_\delta$-diagonals after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.CocountableRefinement.regularDiagonal
lean_proof: TopologyByExample.CocountableRefinement.regularDiagonal h1
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a space with a [regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
has a regular $G_\delta$-diagonal.

## Proof

In the square of the refinement, the original open neighbourhoods
of the diagonal remain open. Their refined closures contain the
diagonal and lie in their original closures, so any countable family
witnessing the property still works. $\blacksquare$
