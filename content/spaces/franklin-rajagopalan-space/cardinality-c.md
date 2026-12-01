---
value: independent
cases:
- axioms: [tower-number-continuum]
  value: true
  status: lean
  lean: TopologyByExample.TowerCardinalityCases.continuum
  lean_proof: "TopologyByExample.TowerCardinalityCases.continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal"
- axioms: [~tower-number-continuum]
  value: false
  status: lean
  lean: TopologyByExample.TowerCardinalityCases.not_continuum
  lean_proof: "TopologyByExample.TowerCardinalityCases.not_continuum TopologyByExample.ResidualContinuumCardinalities.franklinRajagopalan_cardinal"
---
The space has [cardinality $\mathfrak t$](results/cardinality.md). If $\mathfrak t=\mathfrak c$ it has continuum cardinality; otherwise $\mathfrak t<\mathfrak c$, since the tower number is at most continuum. $\blacksquare$
