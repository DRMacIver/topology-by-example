---
value: independent
cases:
- axioms: [continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.DiscreteAlephOmega.le
- axioms: [~continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.DiscreteAlephOmega.not_le
---
The [cardinality](results/cardinality.md) is $\aleph_\omega$, so the bound holds
exactly when [$\aleph_\omega\le\mathfrak c$](../../axioms/continuum-at-least-aleph-omega.md).
$\blacksquare$
