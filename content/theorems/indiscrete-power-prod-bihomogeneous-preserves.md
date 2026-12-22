---
name: "Power-continuum indiscrete product preserves bihomogeneity"
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [~arg1.bihomogeneous, result.bihomogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.bihomogeneous_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.bihomogeneous_prod"
---
## Statement

If $X$ is [bihomogeneous](../properties/bihomogeneous.md), then so is its [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X\times I_{2^{\mathfrak c}}$.

## Proof

Given $(x,i)$ and $(y,j)$, take a homeomorphism $g$ of $X$ interchanging $x$ and $y$, and the transposition $\sigma$ of $i$ and $j$ (the identity if $i=j$). Then $g\times\sigma$ is a homeomorphism interchanging the two points. $\blacksquare$
