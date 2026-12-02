---
value: independent
cases:
- axioms:
  - ch
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
- axioms:
  - ~ch
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
---
The underlying set has [cardinality $\aleph_1$](results/cardinality.md). Under CH this equals $\mathfrak c$; if CH fails it is strictly smaller than $\mathfrak c$. Both alternatives are consistent with $\mathfrak b=\aleph_1$. $\blacksquare$
