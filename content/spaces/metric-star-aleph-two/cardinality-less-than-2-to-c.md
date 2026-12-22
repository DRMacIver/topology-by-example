---
value: independent
cases:
- axioms: [gch]
  value: false
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephTwo_not_lt_of_gch
- axioms: [power-continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephTwo_lt_power
---
The cardinality is $\aleph_0 \cdot \aleph_2 + 1 = \aleph_2$. Under the [generalized continuum hypothesis](../../axioms/gch.md) $\mathfrak c = \aleph_1$ and $2^{\mathfrak c} = \aleph_2$. If [$\aleph_\omega \le 2^{\mathfrak c}$](../../axioms/power-continuum-at-least-aleph-omega.md), then $\aleph_2 < \aleph_\omega \le 2^{\mathfrak c}$. $\blacksquare$
