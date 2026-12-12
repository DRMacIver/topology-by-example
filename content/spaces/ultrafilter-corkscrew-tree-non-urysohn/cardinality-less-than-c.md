---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.DispersionCardinality.nonUrysohnTree_card"
---
The tree has [cardinality $\aleph_1$](results/cardinality.md). Under the [continuum hypothesis](../../axioms/ch.md), $\aleph_1=\mathfrak{c}$. If the hypothesis fails, $\aleph_1<\mathfrak{c}$.
