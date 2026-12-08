---
name: A nonempty product is weakly infinite-dimensional only if both factors are
kind: transfer
operator: product
clauses:
- - ~result.weakly-infinite-dimensional
  - arg1.weakly-infinite-dimensional
- - ~result.weakly-infinite-dimensional
  - arg2.weakly-infinite-dimensional
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_weaklyInfiniteDimensional_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md), then both $X$ and $Y$ are weakly infinite-dimensional.

## Proof

Disjoint closed pairs in either factor pull back to disjoint closed pairs in $X \times Y$, and partitions in $X \times Y$ restrict to partitions on a fibre with empty intersection. $\blacksquare$
