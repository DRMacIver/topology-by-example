---
name: Small diagonals after countable deletions
kind: transfer
operator: cocountable-refinement
rule: all-implies
property: small-diagonal
status: lean
lean: TopologyByExample.CocountableRefinement.smallDiagonal
lean_proof: TopologyByExample.CocountableRefinement.smallDiagonal h1
---
## Statement

The [cocountable refinement](../operators/cocountable-refinement.md)
of a space with a [small diagonal](../properties/small-diagonal.md)
has a small diagonal.

## Proof

From an uncountable set of pairs off the diagonal choose an
uncountable subset whose closure in the original square misses
the diagonal. Its closure in the square of the refinement can only
be smaller. $\blacksquare$
