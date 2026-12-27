---
value: independent
cases:
- axioms: [ch]
  value: true
  status: lean
  lean: TopologyByExample.SuccessorEdgePlank.closedDiscrete_of_ch
- axioms: [~ch]
  value: false
  status: lean
  lean: TopologyByExample.SuccessorEdgePlank.no_closedDiscrete_of_not_ch
---
The top edge is closed as the inverse image of $\{\Omega\}$ under
the second projection. It is discrete because the vertical lines
through its points are open. It has size $\aleph_1$, which under
[the continuum hypothesis](../../axioms/ch.md) is $\mathfrak c$.
If the continuum hypothesis fails then
[the entire space is smaller than $\mathfrak c$](cardinality-less-than-c.md). $\blacksquare$
