---
name: A nonempty product has dimension at most one only if both factors do
kind: transfer
operator: product
clauses:
- - ~result.dim-at-most-one
  - arg1.dim-at-most-one
- - ~result.dim-at-most-one
  - arg2.dim-at-most-one
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ has [dimension at most one](../properties/dim-at-most-one.md), then both $X$ and $Y$ have dimension at most one.

## Proof

Pulling back a finite open cover along the coordinate projection and restricting an order-at-most-two open shrinking to a fibre witnesses dimension at most one on each factor. $\blacksquare$
