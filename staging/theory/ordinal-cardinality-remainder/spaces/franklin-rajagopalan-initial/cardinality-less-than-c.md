---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial"
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under CH this equals $\mathfrak c$; if CH fails, $\aleph_1<\mathfrak c$. $\blacksquare$
