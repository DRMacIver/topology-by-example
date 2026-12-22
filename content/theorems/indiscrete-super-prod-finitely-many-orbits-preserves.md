---
name: "Double-power-continuum indiscrete product preserves finitely many orbits"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~arg1.finitely-many-orbits, result.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.finitelyManyOrbits_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.finitelyManyOrbits_prod"
---
## Statement

If $X$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then so does its [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$.

## Proof

Fix a point $i$ of the second factor and let the finite set $S$ meet every orbit of $X$. For every $g$, $s\in S$ and $j$, some $g\times\sigma$ takes $(s,i)$ to $(g(s),j)$, so $S\times\{i\}$ meets every orbit of the product. $\blacksquare$
