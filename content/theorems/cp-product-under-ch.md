---
name: Two Fréchet–Urysohn pointwise function spaces whose product fails the property
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.PointwiseFunctionSpace.exists_not_frechet_prod_of_ch
concerns:
  properties: [frechet-urysohn, tychonoff-space]
  operators: [product, pointwise-function-space]
references:
  - source: miller-tsaban-zdomskyy-products
    locator: Theorems 3.2 and 4.2 and Corollary 6.1
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
There are Tychonoff spaces $X,Y$ for which $C_p(X)$ and $C_p(Y)$
are [Fréchet–Urysohn](../properties/frechet-urysohn.md) while
$C_p(X)\times C_p(Y)$ fails to be Fréchet–Urysohn.

## Proof

Take [two γ-subspaces of Cantor space](gamma-pair-under-ch.md)
whose disjoint sum fails the γ-property.
By the [Gerlits–Nagy theorem](gerlits-nagy-pointwise-functions.md)
each real pointwise function space is Fréchet–Urysohn.
The [product criterion](cp-product-frechet.md) gives the failure
for their product. $\blacksquare$
