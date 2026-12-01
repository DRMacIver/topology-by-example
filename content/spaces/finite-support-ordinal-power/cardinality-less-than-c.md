---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.FiniteSupportOrdinalPower.cardinality"
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under CH this equals $\mathfrak c$. If CH fails, $\aleph_1<\mathfrak c$. $\blacksquare$
