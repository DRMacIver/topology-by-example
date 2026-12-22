---
value: independent
cases:
- axioms: [continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephOmega_le
- axioms: [~continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephOmega_not_le
---
The cardinality is $\aleph_0 \cdot \aleph_\omega + 1 = \aleph_\omega$, so the bound holds exactly when [$\aleph_\omega\le\mathfrak c$](../../axioms/continuum-at-least-aleph-omega.md). $\blacksquare$
