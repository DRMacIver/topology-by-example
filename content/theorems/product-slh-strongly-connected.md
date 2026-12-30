---
name: Strong connectedness in strongly locally homogeneous products
kind: transfer
operator: product
conditions: [arg2.nonempty]
clauses:
  - [~result.strongly-locally-homogeneous, ~arg1.connected, arg1.r1, arg1.strongly-connected]
exchange: true
status: lean
lean: TopologyByExample.StrongLocalProducts.stronglyConnected
lean_proof: "fun h k ↦ let _ := h; let _ := k; or_iff_not_imp_left.mpr (TopologyByExample.StrongLocalProducts.stronglyConnected (X := X) (Y := Y))"
---
## Statement

Suppose $X\times Y$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and $Y$ is nonempty. If $X$ is [connected](../properties/connected.md)
and fails [$R_1$](../properties/r1.md), then $X$ is
[strongly connected](../properties/strongly-connected.md).

## Proof

Fix $y\in Y$. The [argument with Hausdorff-valued functions](product-slh-hausdorff-valued-functions.md)
gives a point $(b,y)$ near which every continuous real function on the
product is constant. This property is invariant under homeomorphisms.
The orbits of the homeomorphism group of the product are open by strong
local homogeneity. The connected set $X\times\{y\}$ therefore lies in a
single orbit, so every continuous real function on the product is locally
constant at every point of that set.

Apply this to $(x,t)\mapsto f(x)$ for a continuous real function $f$
on $X$. Then $f$ is locally constant on $X$ and hence constant by
connectedness. $\blacksquare$
