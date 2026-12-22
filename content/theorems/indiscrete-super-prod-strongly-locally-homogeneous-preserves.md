---
name: "Double-power-continuum indiscrete product preserves strong local homogeneity"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.strongly-locally-homogeneous, result.strongly-locally-homogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.stronglyLocallyHomogeneous_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.stronglyLocallyHomogeneous_prod"
---
## Statement

If $X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md), then so is its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$.

## Proof

An open neighbourhood of $(x,i)$ contains one of the form $V$ times the second factor. Choose an open $U\ni x$ inside $V$ on which homeomorphisms supported in $U$ act transitively. Given $(b,j),(c,k)$ with $b,c\in U$, take such a $g$ with $g(b)=c$. Following $g\times\mathrm{id}$ by the transposition of $(c,j)$ and $(c,k)$ takes $(b,j)$ to $(c,k)$ and fixes every point outside $U$ times the second factor. $\blacksquare$
