---
value: independent
cases:
- axioms:
  - ch
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
- axioms:
  - ~ch
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.TodorcevicStrongSSpace.cardinality
---
By the [cardinality calculation](results/cardinality.md), the underlying set $\omega_1$ has cardinality $\aleph_1$. Under the [continuum hypothesis](../../axioms/ch.md), $\aleph_1 = \mathfrak{c}$; under its negation, $\aleph_1 < \mathfrak{c}$. $\blacksquare$
