---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.CohenModifiedPlank.not_cardinalityLessThanContinuum_of_ch
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.CohenModifiedPlank.cardinalityLessThanContinuum_of_not_ch
---
The carrier has [cardinality $\aleph_1$](results/cardinality.md). Under CH this equals $\mathfrak c$; if CH fails, $\aleph_1<\mathfrak c$. $\blacksquare$
