---
name: Normal products with the real line
kind: general
status: lean
lean: TopologyByExample.normalSpace_prod_real_of_countablyParacompactSpace
---
## Statement

If $X$ is normal and countably paracompact, then $X\times\mathbb R$ is normal.

## Proof

The sets $X\times[n,n+1]$, indexed by $n\in\mathbb Z$, form a locally finite
closed cover of the product. Each is normal by
[Dowker's product characterization](dowker-product-characterization.md), since
$[n,n+1]$ is homeomorphic to the unit interval. Apply
[normality from a locally finite closed cover](normal-locally-finite-closed-cover.md).
$\blacksquare$
