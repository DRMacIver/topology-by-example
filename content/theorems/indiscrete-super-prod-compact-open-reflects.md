---
name: "Double-power-continuum indiscrete product reflects compact-open homeomorphism groups"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
status: lean
lean: TopologyByExample.IndiscreteHomeo.compactOpen_reflects
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.compactOpen_reflects (I := TopologyByExample.IndiscreteSuperReal)"
---
## Statement

If the [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), then so does $X$.

## Proof

The map $g\mapsto g\times\mathrm{id}$ from the homeomorphism group of $X$ to that of $X\times I_{2^{2^{\mathfrak c}}}$ is a homomorphism. It is continuous for the compact-open topologies, because the projection $\pi$ to $X$ induces the topology of the product and $\pi\circ(g\times\mathrm{id})=g\circ\pi$ depends continuously on $g$. Fix a point $i$ of the second factor. The map $h\mapsto\pi\circ h(\cdot,i)$ is continuous and recovers $g$ from $g\times\mathrm{id}$. So composition and inversion for $X$ are obtained from those for the product by continuous maps. $\blacksquare$
