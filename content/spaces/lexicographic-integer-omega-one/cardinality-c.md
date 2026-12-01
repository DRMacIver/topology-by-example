---
value: independent
cases:
- axioms:
  - continuum-power-aleph-one
  value: true
  status: lean
  lean: TopologyByExample.CardinalArithmeticCases.lexicographic_continuum
- axioms:
  - ~continuum-power-aleph-one
  value: false
  status: lean
  lean: TopologyByExample.CardinalArithmeticCases.lexicographic_not_continuum
---
The space has [cardinality $2^{\aleph_1}$](results/cardinality.md). It therefore has continuum cardinality exactly when $2^{\aleph_1}=\mathfrak c$. $\blacksquare$
