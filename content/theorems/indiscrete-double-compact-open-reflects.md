---
name: "Indiscrete double reflects compact-open homeomorphism groups"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.compact-open-homeo-group, arg1.compact-open-homeo-group]
status: lean
lean: TopologyByExample.IndiscreteHomeo.compactOpen_reflects
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.compactOpen_reflects (I := TopologyByExample.IndiscreteBool)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md), then so does $X$.

## Proof

The map $g\mapsto g\times\mathrm{id}$ from the homeomorphism group of $X$ to that of $X\times I_2$ is a homomorphism. It is continuous for the compact-open topologies, because the projection $\pi$ to $X$ induces the topology of the product and $\pi\circ(g\times\mathrm{id})=g\circ\pi$ depends continuously on $g$. Fix a point $i$ of the second factor. The map $h\mapsto\pi\circ h(\cdot,i)$ is continuous and recovers $g$ from $g\times\mathrm{id}$. So composition and inversion for $X$ are obtained from those for the product by continuous maps. $\blacksquare$
