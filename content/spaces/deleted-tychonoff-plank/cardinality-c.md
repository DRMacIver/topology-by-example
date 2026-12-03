---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalities.deletedTychonoff"
---
The deleted Tychonoff plank has [cardinality $\aleph_1$](results/cardinality.md). Under the [continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$, whereas under its negation $\aleph_1 < \mathfrak{c}$. $\blacksquare$
