---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.TailCleanup2MainClosures.openNatTychonoffPlank_cardinality"
---
The space is the disjoint union of $\mathbb{N}$ and the Tychonoff plank $[0, \omega_1] \times [0, \omega]$, which has cardinality $\aleph_1$. Under [the continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$; if the continuum hypothesis fails, then $\aleph_1 < \mathfrak{c}$. $\blacksquare$
