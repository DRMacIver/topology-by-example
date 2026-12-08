---
name: A nonempty product is countable-dimensional only if both factors are
kind: transfer
operator: product
clauses:
- - ~result.countable-dimensional
  - arg1.countable-dimensional
- - ~result.countable-dimensional
  - arg2.countable-dimensional
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_countableDimensional_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [countable-dimensional](../properties/countable-dimensional.md), then both $X$ and $Y$ are countable-dimensional.

## Proof

Each factor embeds as a subspace inside $X \times Y$, inheriting any countable cover by zero-dimensional subspaces. $\blacksquare$
