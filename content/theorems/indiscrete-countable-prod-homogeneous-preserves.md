---
name: "Countable indiscrete product preserves homogeneity"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [~arg1.homogeneous, result.homogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.homogeneous_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.homogeneous_prod"
---
## Statement

If $X$ is [homogeneous](../properties/homogeneous.md), then so is its [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$.

## Proof

Given $(x,i)$ and $(y,j)$, take a homeomorphism $g$ of $X$ with $g(x)=y$ and a permutation $\sigma$ of the second factor with $\sigma(i)=j$. Then $g\times\sigma$ is a homeomorphism, since every permutation of an indiscrete space is continuous. $\blacksquare$
