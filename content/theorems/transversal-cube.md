---
name: 'Either transversal dichotomy excludes the Cantor cube of weight $\mathfrak b$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.omitsCube
---
## Statement

Write $2^{\mathfrak b}$ for the product of $\mathfrak b$ copies of the
discrete two-point space, where $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
If a space $X$ has the
[full](../properties/full-transversal-dichotomy.md) or
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md),
it contains no subspace homeomorphic to $2^{\mathfrak b}$.

## Proof

Both dichotomies fail on the cube by the
[large product obstruction](transversal-grid-product.md), since every
factor is discrete of size two. Both the
[full](subspace-full-transversal.md) and the
[partial](subspace-partial-transversal.md) dichotomy pass to subspaces. $\blacksquare$
