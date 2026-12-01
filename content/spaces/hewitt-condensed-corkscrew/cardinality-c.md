---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.HewittCondensedCorkscrew.cardinality"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.HewittCondensedCorkscrew.cardinality"
---
By the [cardinality calculation](results/cardinality.md), the condensed corkscrew has $\aleph_1$ points. Under CH this equals $\mathfrak c$, while under its negation $\aleph_1<\mathfrak c$. $\blacksquare$
