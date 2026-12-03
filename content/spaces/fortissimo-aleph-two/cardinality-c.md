---
value: independent
cases:
- axioms:
  - continuum-aleph-two
  value: true
  status: lean
  lean: TopologyByExample.CardinalArithmeticCases.fortissimo_continuum
- axioms:
  - ~continuum-aleph-two
  value: false
  status: lean
  lean: TopologyByExample.CardinalArithmeticCases.fortissimo_not_continuum
---
The space has [cardinality $\aleph_2$](results/cardinality.md), which equals the continuum exactly when [$\mathfrak{c} = \aleph_2$](../../axioms/continuum-aleph-two.md). $\blacksquare$
