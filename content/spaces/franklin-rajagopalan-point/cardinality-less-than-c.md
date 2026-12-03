---
value: independent
cases:
- axioms: [tower-number-continuum]
  value: false
  status: lean
  lean: TopologyByExample.TowerCardinalityCases.not_less
  lean_proof: "TopologyByExample.TowerCardinalityCases.not_less TopologyByExample.TowerCardinalityCases.point"
- axioms: [~tower-number-continuum]
  value: true
  status: lean
  lean: TopologyByExample.TowerCardinalityCases.less
  lean_proof: "TopologyByExample.TowerCardinalityCases.less TopologyByExample.TowerCardinalityCases.point"
---
The space has [cardinality $\mathfrak{t}$](results/cardinality.md). If [$\mathfrak{t} = \mathfrak{c}$](../../axioms/tower-number-continuum.md), its cardinality is not strictly less than $\mathfrak{c}$; otherwise $\mathfrak{t} < \mathfrak{c}$, since [the tower number is at most the continuum](../../theorems/tower-number-at-most-continuum.md). $\blacksquare$
