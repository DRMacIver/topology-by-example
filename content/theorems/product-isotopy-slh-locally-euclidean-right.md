---
name: Product of a locally Euclidean left factor with an isotopy strongly locally homogeneous space
kind: transfer
operator: product
conditions: [arg2.isotopy-slh]
clauses:
  - [~arg1.completely-regular, ~arg1.locally-euclidean, ~arg2.completely-regular, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.ProductIsotopySLH.prod_slh_of_isotopySLH_right
lean_proof: "fun h1 h2 h3 ↦ by let := c1; let := h1; let := h3; exact TopologyByExample.ProductIsotopySLH.prod_slh_of_isotopySLH_right h2"
---
## Statement

If $X$ is [completely regular](../properties/completely-regular.md) and
[locally Euclidean](../properties/locally-euclidean.md), and $Y$ is completely
regular and [isotopy strongly locally homogeneous](product-isotopy-slh-locally-euclidean-left.md), then $X \times Y$ is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).

## Proof

Exchanging the factors is a homeomorphism from $X \times Y$ to $Y \times X$, so
this is the
[result with the isotopy strongly locally homogeneous factor on the left](product-isotopy-slh-locally-euclidean-left.md). $\blacksquare$
