---
name: A nonempty product is finite-dimensional only if both factors are
kind: transfer
operator: product
clauses:
- - ~result.finite-dimensional
  - arg1.finite-dimensional
- - ~result.finite-dimensional
  - arg2.finite-dimensional
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_finiteDimensional_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_finiteDimensional_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_finiteDimensional_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [finite-dimensional](../properties/finite-dimensional.md), then both $X$ and $Y$ are finite-dimensional.

## Proof

Pulling back a finite open cover along the coordinate projection and restricting a finite-order open shrinking to a fibre preserves covering dimension bounds. $\blacksquare$
