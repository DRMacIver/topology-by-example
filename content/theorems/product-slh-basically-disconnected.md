---
name: Basic disconnectedness in strongly locally homogeneous products
kind: transfer
operator: product
clauses:
  - [~result.strongly-locally-homogeneous, arg1.r1, arg2.basically-disconnected]
exchange: true
status: lean
lean: TopologyByExample.StrongLocalProducts.basicallyDisconnected
lean_proof: "fun h ↦ let _ := h; or_iff_not_imp_left.mpr (TopologyByExample.StrongLocalProducts.basicallyDisconnected (X := X) (Y := Y))"
---
## Statement

If $X\times Y$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and $X$ fails [$R_1$](../properties/r1.md), then $Y$ is
[basically disconnected](../properties/basically-disconnected.md).

## Proof

Every continuous real function on $Y$ is
[locally constant](product-slh-hausdorff-valued-functions.md).
Its cozero set is therefore clopen and equals its own closure. $\blacksquare$
