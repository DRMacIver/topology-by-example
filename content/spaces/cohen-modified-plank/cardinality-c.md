---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.CohenModifiedPlank.cardinalityContinuum_of_ch
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.CohenModifiedPlank.not_cardinalityContinuum_of_not_ch
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under [the continuum hypothesis](../../axioms/ch.md) this equals $\mathfrak{c}$; if the continuum hypothesis fails, $\aleph_1 < \mathfrak{c}$. $\blacksquare$
