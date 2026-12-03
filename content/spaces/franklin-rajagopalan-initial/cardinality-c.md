---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.OrdinalCardinalityRemainder.franklinRajagopalanInitial"
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under the [continuum hypothesis](../../axioms/ch.md), $\aleph_1 = \mathfrak{c}$; if the continuum hypothesis fails, $\aleph_1 < \mathfrak{c}$. $\blacksquare$
