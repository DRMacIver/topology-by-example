---
value: independent
cases:
- axioms:
  - continuum-above-aleph-two
  value: true
  status: lean
  lean: TopologyByExample.CardinalArithmeticCases.fortissimo_less
- axioms:
  - ~continuum-above-aleph-two
  value: false
  status: lean
  lean: TopologyByExample.CardinalArithmeticCases.fortissimo_not_less
---
The space has [cardinality $\aleph_2$](results/cardinality.md), which is strictly smaller than the continuum exactly when [$\aleph_2 < \mathfrak{c}$](../../axioms/continuum-above-aleph-two.md). $\blacksquare$
