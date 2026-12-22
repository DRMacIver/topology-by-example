---
value: independent
cases:
- axioms: [power-continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephOmega_lt_power
- axioms: [~power-continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephOmega_not_lt_power
---
The cardinality is $\aleph_0 \cdot \aleph_\omega + 1 = \aleph_\omega$. Since [equality is impossible](../discrete-aleph-omega/results/cofinality.md), the strict bound holds exactly when [$\aleph_\omega\le 2^{\mathfrak c}$](../../axioms/power-continuum-at-least-aleph-omega.md). $\blacksquare$
