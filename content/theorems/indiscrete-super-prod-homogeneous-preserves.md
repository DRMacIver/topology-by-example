---
name: "Double-power-continuum indiscrete product preserves homogeneity"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.homogeneous, result.homogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.homogeneous_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.homogeneous_prod"
---
## Statement

If $X$ is [homogeneous](../properties/homogeneous.md), then so is its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$.

## Proof

Given $(x,i)$ and $(y,j)$, take a homeomorphism $g$ of $X$ with $g(x)=y$ and a permutation $\sigma$ of the second factor with $\sigma(i)=j$. Then $g\times\sigma$ is a homeomorphism, since every permutation of an indiscrete space is continuous. $\blacksquare$
