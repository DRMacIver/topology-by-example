---
value: independent
cases:
- axioms:
  - ch
  value: true
  status: lean
  lean: TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_continuum_of_ch
- axioms:
  - ~ch
  value: false
  status: lean
  lean: TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_not_continuum_of_not_ch
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under the
[continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$, whereas under its
negation $\aleph_1 < \mathfrak{c}$. $\blacksquare$
