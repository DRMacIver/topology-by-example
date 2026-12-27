---
value: independent
cases:
- axioms: [ch]
  value: false
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.not_less_of_ch TopologyByExample.SuccessorEdgePlank.cardinality"
- axioms: [~ch]
  value: true
  status: lean
  lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
  lean_proof: "TopologyByExample.OrdinalCardinalities.less_of_not_ch TopologyByExample.SuccessorEdgePlank.cardinality"
---
The [cardinality of the plank](cardinality-aleph-one.md) is $\aleph_1$,
which is at most $\mathfrak c$. The inequality is strict precisely
when the [continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
