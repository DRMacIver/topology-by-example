---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.CofiniteOrdinalColumns.cardinality"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.CofiniteOrdinalColumns.cardinality"
---
The space has [size $\aleph_1$](cardinality-aleph-one.md).
Equality with the continuum is exactly the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
