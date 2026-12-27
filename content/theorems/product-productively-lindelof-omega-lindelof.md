---
name: Productively Lindelöf factors preserve Lindelöf finite powers
kind: transfer
operator: product
clauses:
  - [~arg1.productively-lindelof, ~arg2.omega-lindelof, result.omega-lindelof]
exchange: true
lean_proof: >-
  TopologyByExample.ProductivelyLindelof.prod_omega
status: lean
lean: TopologyByExample.ProductivelyLindelof.prod_omega
---
## Statement

The [product](../operators/product.md) of a [productively Lindelöf](../properties/productively-lindelof.md) space $X$ and an [ω-Lindelöf](../properties/omega-lindelof.md)
space $Y$ is ω-Lindelöf.

## Proof

For every positive integer $n$, the space $X^n$ is
[productively Lindelöf](product-productively-lindelof.md), and $Y^n$ is
[Lindelöf](omega-lindelof-finite-powers.md). Hence $(X\times Y)^n$,
homeomorphic to $X^n\times Y^n$, is Lindelöf. The zeroth power is a
singleton. Use the [finite power criterion](omega-lindelof-finite-powers.md). $\blacksquare$
