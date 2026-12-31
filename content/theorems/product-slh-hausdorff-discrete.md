---
name: Discrete factors in strongly locally homogeneous products
kind: transfer
operator: product
clauses:
  - [~result.strongly-locally-homogeneous, ~arg2.t2, arg1.r1, arg2.discrete]
exchange: true
status: lean
lean: TopologyByExample.StrongLocalProducts.discrete
lean_proof: "fun h k ↦ let _ := h; let _ := k; or_iff_not_imp_left.mpr (TopologyByExample.StrongLocalProducts.discrete (X := X) (Y := Y))"
---
## Statement

Suppose $X\times Y$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and $X$ fails [$R_1$](../properties/r1.md). If $Y$ is
[Hausdorff](../properties/t2.md), it is [discrete](../properties/discrete.md).

## Proof

The identity on $Y$ is [locally constant](product-slh-hausdorff-valued-functions.md),
so every singleton is open. $\blacksquare$
