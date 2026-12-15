---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.StationaryStaircase.mk_eq_aleph_one"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.StationaryStaircase.mk_lt_continuum
---
The space has [cardinality $\aleph_1$](cardinality-aleph-one.md). Under [the continuum hypothesis](../../axioms/ch.md), $\aleph_1 = \mathfrak{c}$; if the continuum hypothesis fails, $\aleph_1 < \mathfrak{c}$. $\blacksquare$
