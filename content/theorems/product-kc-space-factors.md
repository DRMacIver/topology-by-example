---
name: Products of nonempty spaces reflect KC
kind: transfer
operator: product
clauses:
  - [~result.kc-space, arg1.kc-space]
  - [~result.kc-space, arg2.kc-space]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.kcSpace_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.kcSpace_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.kcSpace_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [KC](../properties/kc-space.md), then both $X$ and $Y$ are KC.

## Proof

Fixing a point in one factor embeds the other as a subspace; if $K$ is compact in that factor, its corresponding fibre is compact and hence closed in $X \times Y$, so $K$ is closed in the factor. $\blacksquare$
