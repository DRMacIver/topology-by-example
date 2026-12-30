---
name: 'Covering dimension of finite products of resolved prisms'
kind: general
concerns:
  properties: [finite-dimensional, dim-at-most-one, compact, t2]
status: lean
lean: TopologyByExample.LuzinResolution.product_dimension
---
## Statement

A product of $n$ [resolved prisms](resolved-prism.md) has
[covering dimension](../properties/finite-dimensional.md)
exactly $3n$, for arbitrary choices of sites.

## Proof

Write $d=3n$. By [cubical approximation](resolved-prism-cubical-approximation.md)
the product is a compact Hausdorff space with arbitrarily close
retractions onto copies of $[0,1]^d$. This cube has covering
dimension [at most $d$](covering-dimension-cube-product.md),
using a singleton for the zero-dimensional factor. The
[dimension approximation argument](covering-dimension-via-approximation.md)
therefore gives the upper bound.

For $d>0$ the Lebesgue covering theorem for the cube gives the
matching lower bound. Indeed an open cover of the cube by small
boxes, none meeting two opposite faces, admits no open shrinking
of multiplicity at most $d$. A copy of the cube inside the product
is closed by compactness, and
[closed subspaces inherit dimension bounds](closed-subspace-covering-dimension.md).
For $d=0$ the product is a singleton. $\blacksquare$
