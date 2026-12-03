---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.doubledEndpoint"
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under
[the continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$; if
the continuum hypothesis fails, then $\aleph_1 < \mathfrak{c}$. $\blacksquare$
