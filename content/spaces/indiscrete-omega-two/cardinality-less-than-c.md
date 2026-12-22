---
value: independent
cases:
- axioms: [continuum-above-aleph-two]
  value: true
  status: lean
  lean: TopologyByExample.IndiscreteOrdinals.aleph_two_lt
- axioms: [~continuum-above-aleph-two]
  value: false
  status: lean
  lean: TopologyByExample.IndiscreteOrdinals.aleph_two_not_lt
---
The cardinality is $\aleph_2$, so the bound is the statement [$\aleph_2 < \mathfrak c$](../../axioms/continuum-above-aleph-two.md). $\blacksquare$
