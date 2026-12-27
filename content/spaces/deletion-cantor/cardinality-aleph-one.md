---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.CountableDeletion.aleph_one_ch
    lean_proof: 'TopologyByExample.CountableDeletion.aleph_one_ch (TopologyByExample.CountableDeletion.power_crowded (X := Bool))'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.CountableDeletion.not_aleph_one_not_ch
    lean_proof: 'TopologyByExample.CountableDeletion.not_aleph_one_not_ch (TopologyByExample.CountableDeletion.power_crowded (X := Bool))'
---
This refinement has
[cardinality $\mathfrak c$](../../families/countable-deletions/values/cardinality-c.md).
Its cardinality is therefore $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
