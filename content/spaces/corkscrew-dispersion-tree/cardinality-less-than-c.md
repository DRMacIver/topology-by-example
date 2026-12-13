---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TailCleanup2MainClosures.corkscrewDispersionTreeUnit_cardinality"
---
The space is built from $\omega_1$-indexed copies of countable sets together with a single apex, so it has cardinality $\aleph_1$. Under [the continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$; if the continuum hypothesis fails, then $\aleph_1 < \mathfrak{c}$. $\blacksquare$
