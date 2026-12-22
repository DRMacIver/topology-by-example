---
value: independent
cases:
- axioms: [continuum-above-aleph-two]
  value: true
  status: lean
  lean: TopologyByExample.DiscreteAlephTwo.lt
- axioms: [~continuum-above-aleph-two]
  value: false
  status: lean
  lean: TopologyByExample.DiscreteAlephTwo.not_lt
---
The cardinality is $\aleph_2$, so it is less than $\mathfrak c$ exactly when [$\aleph_2 < \mathfrak c$](../../axioms/continuum-above-aleph-two.md). $\blacksquare$
