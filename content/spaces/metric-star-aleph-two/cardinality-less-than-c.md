---
value: independent
cases:
- axioms: [continuum-above-aleph-two]
  value: true
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephTwo_lt
- axioms: [~continuum-above-aleph-two]
  value: false
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephTwo_not_lt
---
The cardinality is $\aleph_0 \cdot \aleph_2 + 1 = \aleph_2$, so it is less than $\mathfrak c$ exactly when [$\aleph_2 < \mathfrak c$](../../axioms/continuum-above-aleph-two.md). $\blacksquare$
