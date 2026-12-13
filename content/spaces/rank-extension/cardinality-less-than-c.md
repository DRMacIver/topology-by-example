---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.RankExtension.cardinality"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.RankExtension.cardinality"
---
## Proof

Adding two points to the set of countable ordinals leaves its
cardinality $\aleph_1$ unchanged. This cardinal equals $\mathfrak c$ under the continuum hypothesis and is strictly smaller otherwise.
