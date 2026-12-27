---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.not_less_of_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.not_less_of_ch (TopologyByExample.CountableDeletion.cardinality TopologyByExample.CountableDeletion.Moore.cardinality)'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.less_of_not_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.less_of_not_ch (TopologyByExample.CountableDeletion.cardinality TopologyByExample.CountableDeletion.Moore.cardinality)'
---
The space has [cardinality $\aleph_1$](../../families/countable-deletions/values/cardinality-aleph-one.md).
Since $\aleph_1\le\mathfrak c$, this is strictly less than $\mathfrak c$
exactly when the [continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
