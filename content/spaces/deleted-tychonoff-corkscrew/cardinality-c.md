---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.DeletedTychonoffCorkscrew.cardinality"
---
By the [cardinality calculation](results/cardinality.md), the deleted Tychonoff corkscrew has
$\aleph_1$ points. Under the [continuum hypothesis](../../axioms/ch.md) this equals
$\mathfrak{c}$, whereas under its negation $\aleph_1 < \mathfrak{c}$. $\blacksquare$
