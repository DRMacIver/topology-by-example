---
name: Fixed points on products with odd Euler characteristic and a rationally acyclic factor
kind: general
concerns:
  operators: [product]
  properties: [compact, cw-complex, rationally-acyclic, euler-characteristic-zero, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.fixedPoint_prod_of_odd_euler
---
## Statement

Let $X,Y$ be [compact](../properties/compact.md)
[CW complexes](../properties/cw-complex.md). Suppose $\chi(X)$
is odd, every rational Betti number of $X$ is at most one and
$Y$ is [rationally acyclic](../properties/rationally-acyclic.md).
Every continuous self-map of $X\times Y$ with a homotopy left
inverse has a fixed point.

## Proof

By the [projection isomorphism](lefschetz-numbers-acyclic-product.md),
the rational Betti numbers of $X\times Y$ are precisely those of $X$.
In particular $\chi(X\times Y)=\chi(X)$. Apply the
[odd Euler characteristic criterion](cw-odd-euler-homeomorphism-fixed-point.md)
to the compact [CW product](product-cw-complex-locally-compact.md).
$\blacksquare$
