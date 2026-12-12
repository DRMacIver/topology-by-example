---
value: independent
cases:
- axioms: [continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.DispersionCardinality.rudin_continuum
- axioms: [~continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.DispersionCardinality.rudin_not_continuum
---
The tail $X$ has [the same cardinality as its base](results/cardinality.md). The [comparison for Rudin’s Dowker space](../rudin-dowker-space/cardinality-c.md) therefore gives $|X|=\mathfrak{c}$ exactly when $\aleph_\omega\leq\mathfrak{c}$.
