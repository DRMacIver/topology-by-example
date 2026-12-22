---
name: Dimension of a cocountable coarsening of a regular space
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.regular, ~arg1.t1, result.dim-at-most-one]
status: lean
lean: TopologyByExample.CocountableAt.dimAtMostOne_of_regular
lean_proof: "fun hr ht ↦ by let := hr; let := ht; exact (TopologyByExample.CocountableAt.dimAtMostOne_of_regular (p := Classical.choice))"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of a [regular](../properties/regular.md) [$T_1$](../properties/t1.md)
space has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

For the empty space the conclusion is immediate. Otherwise take
a finite open cover $(U_i)$ and choose a member $U_j$
containing the mark $p$. Its complement is countable. In the
original topology the sets $U_i\setminus\{p\}$ are open and
cover that complement, so admit [pairwise disjoint open pieces](regular-disjoint-open-refinement-countable-subset.md)
subordinate to them covering it. The pieces miss $p$ and hence
remain open in the coarsening. Restore $U_j$ to the $j$th piece.
Every point is now covered at most twice. $\blacksquare$
