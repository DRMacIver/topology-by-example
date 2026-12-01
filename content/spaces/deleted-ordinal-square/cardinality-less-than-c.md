---
value: independent
cases:
- axioms:
  - ch
  value: false
  status: lean
  lean: TopologyByExample.DeletedOrdinalSquare.not_cardinalityLessThanContinuum_of_ch
- axioms:
  - ~ch
  value: true
  status: lean
  lean: TopologyByExample.DeletedOrdinalSquare.cardinalityLessThanContinuum_of_not_ch
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under CH this
is $\mathfrak c$; if CH fails, it is strictly smaller than $\mathfrak c$.
$\blacksquare$
