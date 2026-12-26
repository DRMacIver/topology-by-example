---
name: Fixed points on products of the complex projective plane with rationally acyclic complexes
kind: general
concerns:
  operators: [product]
  properties: [compact, cw-complex, rationally-acyclic, fixed-point-property]
status: lean
lean: TopologyByExample.ComplexPlane.fixed_prod
---
## Statement

Let $Y$ be a [rationally acyclic](../properties/rationally-acyclic.md)
compact CW complex. The product $\mathbb{CP}^2\times Y$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

For a self-map of the [complex projective plane](../spaces/complex-projective-plane/fixed-point-property.md),
the Lefschetz number is $1+d+d^2$, where $d$ is the scalar by
which the map acts on second rational homology. This is
$(d+1/2)^2+3/4>0$. The
[product theorem for Lefschetz numbers](lefschetz-numbers-acyclic-product.md)
therefore gives a fixed point for every continuous self-map of
the product. $\blacksquare$
