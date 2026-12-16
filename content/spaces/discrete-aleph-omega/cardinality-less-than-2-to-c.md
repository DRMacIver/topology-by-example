---
value: independent
cases:
- axioms: [power-continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.DiscreteAlephOmega.lt_of_le
- axioms: [~power-continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.DiscreteAlephOmega.not_lt_of_not_le
---
The [cardinality](results/cardinality.md) is $\aleph_\omega$.
Since [equality is impossible](results/cofinality.md), the strict bound holds
exactly when [$\aleph_\omega\le 2^{\mathfrak c}$](../../axioms/power-continuum-at-least-aleph-omega.md).
$\blacksquare$
