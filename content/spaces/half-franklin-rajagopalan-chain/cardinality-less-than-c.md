---
value: independent
cases:
- axioms: [tower-number-continuum]
  value: false
  status: lean
  lean: TopologyByExample.TowerCardinalityCases.not_less
  lean_proof: "TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.HalfFranklinRajagopalanChain.mk_eq"
- axioms: [~tower-number-continuum]
  value: true
  status: lean
  lean: TopologyByExample.TowerCardinalityCases.less
  lean_proof: "TopologyByExample.TowerCardinalityCases.less TopologyByExample.HalfFranklinRajagopalanChain.mk_eq"
---
The space has [cardinality $\mathfrak{t}$](results/cardinality.md). If [$\mathfrak{t} = \mathfrak{c}$](../../axioms/tower-number-continuum.md), its cardinality is not less than $\mathfrak{c}$. Otherwise $\mathfrak{t} < \mathfrak{c}$, since [the tower number is at most the continuum](../../theorems/tower-number-at-most-continuum.md). $\blacksquare$
