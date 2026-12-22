---
name: "Continuum indiscrete product preserves open orbits"
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~arg1.open-orbits, result.open-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.openOrbits_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.openOrbits_prod"
---
## Statement

If $X$ has [open homeomorphism orbits](../properties/open-orbits.md), then so does its [continuum indiscrete product](../operators/indiscrete-continuum-prod.md) $X\times I_{\mathfrak c}$.

## Proof

Let $(y,j)$ lie in the orbit of $(x,i)$. For every $g\in\mathrm{Homeo}(X)$ and every point $k$ of the second factor, some $g\times\sigma$ takes $(y,j)$ to $(g(y),k)$. So the orbit of $(x,i)$ contains the product of the orbit of $y$ with the whole second factor, which is an open neighbourhood of $(y,j)$. $\blacksquare$
