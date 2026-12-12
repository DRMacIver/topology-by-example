---
value: independent
cases:
- axioms: [power-continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.DispersionCardinality.rudin_power
- axioms: [~power-continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.DispersionCardinality.rudin_not_power
---
The tail $X$ has [the same cardinality as its base](results/cardinality.md). The [comparison for Rudin’s Dowker space](../rudin-dowker-space/cardinality-at-most-2-to-c.md) therefore gives $|X|\leq 2^{\mathfrak{c}}$ exactly when $\aleph_\omega\leq 2^{\mathfrak{c}}$.
