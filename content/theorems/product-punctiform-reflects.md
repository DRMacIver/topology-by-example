---
name: A nonempty product is punctiform only if both factors are punctiform
kind: transfer
operator: product
clauses:
- - ~result.punctiform
  - arg1.punctiform
- - ~result.punctiform
  - arg2.punctiform
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_punctiform_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_punctiform_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_punctiform_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [punctiform](../properties/punctiform.md), then both $X$ and $Y$ are punctiform.

## Proof

Each factor embeds as a fibre inside $X \times Y$, so any nondegenerate continuum in a factor produces one in $X \times Y$. $\blacksquare$
