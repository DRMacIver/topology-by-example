---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.continuum_of_ch TopologyByExample.twoOmegaOneTopScottSpace_mk"
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch TopologyByExample.twoOmegaOneTopScottSpace_mk"
---
The underlying set $(\omega_1 \times 2) \oplus 1$ has cardinality $\aleph_1$. Under
[the continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$; if
the continuum hypothesis fails, then $\aleph_1 < \mathfrak{c}$. $\blacksquare$
