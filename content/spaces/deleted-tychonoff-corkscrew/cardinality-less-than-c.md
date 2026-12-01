---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality"
---
By the [cardinality calculation](results/cardinality.md), the deleted corkscrew has $\aleph_1$ points. Under CH this equals $\mathfrak c$, while under its negation $\aleph_1<\mathfrak c$. $\blacksquare$
