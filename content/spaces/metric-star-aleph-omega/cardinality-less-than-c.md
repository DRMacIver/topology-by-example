---
value: independent
cases:
- axioms: [continuum-at-least-aleph-omega]
  value: true
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephOmega_lt
- axioms: [~continuum-at-least-aleph-omega]
  value: false
  status: lean
  lean: TopologyByExample.MetricStarCardinals.alephOmega_not_lt
---
The cardinality is $\aleph_0 \cdot \aleph_\omega + 1 = \aleph_\omega$. This cardinal has countable cofinality, while the cofinality of $\mathfrak c = 2^{\aleph_0}$ is uncountable by König's theorem. So $\aleph_\omega \neq \mathfrak c$, and the strict bound holds exactly when [$\aleph_\omega \le \mathfrak c$](../../axioms/continuum-at-least-aleph-omega.md). $\blacksquare$
