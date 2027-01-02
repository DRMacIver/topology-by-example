---
name: 'A compact group omitting $2^{\mathfrak b}$ has weight below $\mathfrak b$'
kind: general
concerns:
  properties: [admits-topological-group-structure, compact, dyadic, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.Alpha.Transversal.OmitsCube.compact_group
---
## Statement

Write $2^{\mathfrak b}$ for the product of $\mathfrak b$ copies of the
discrete two-point space, where $\mathfrak b$ is the
[bounding number](bounding-dominating-splitting-numbers.md).
Let $G$ be a [compact](../properties/compact.md)
[topological group](../properties/admits-topological-group-structure.md)
containing no copy of $2^{\mathfrak b}$. Then the weight $w(G)$ is
less than $\mathfrak b$.
The group need not be Hausdorff.

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $G$ is [dyadic, has the same weight, and embeds in $G$](compact-group-dyadic-reflection.md).
It therefore also omits the cube. The
[dyadic weight criterion](transversal-cube-dyadic.md)
gives the required bound. $\blacksquare$
