---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephTwo_not_le_of_ch
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephTwo_le_of_not_ch
---
The cardinality is $\aleph_0 \cdot \aleph_2 + 1 = \aleph_2$. Under the [continuum hypothesis](../../axioms/ch.md) $\mathfrak c = \aleph_1 < \aleph_2$. If the continuum hypothesis fails, then $\mathfrak c > \aleph_1$, so $\mathfrak c \ge \aleph_2$. $\blacksquare$
