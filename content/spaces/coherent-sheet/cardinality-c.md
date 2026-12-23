---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.CoherentSheet.mk_eq"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.CoherentSheet.mk_eq"
---
The space has [cardinality $\aleph_1$](../coherent-sheet/cardinality-aleph-one.md). Under [the continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak c$. If the continuum hypothesis fails, then $\aleph_1<\mathfrak c$. $\blacksquare$
