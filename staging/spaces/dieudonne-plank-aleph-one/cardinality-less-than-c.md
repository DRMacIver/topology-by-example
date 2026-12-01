---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.DieudonnePlankCardinality.not_less_of_ch
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.DieudonnePlankCardinality.less_of_not_ch
---
The space has [cardinality $\aleph_1$](results/cardinality.md). Under CH this is $\mathfrak c$, and otherwise $\aleph_1<\mathfrak c$. $\blacksquare$
