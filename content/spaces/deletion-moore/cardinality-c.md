---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.continuum_of_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.continuum_of_ch (TopologyByExample.CountableDeletion.cardinality TopologyByExample.CountableDeletion.Moore.cardinality)'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch
    lean_proof: 'TopologyByExample.OrdinalCardinalities.not_continuum_of_not_ch (TopologyByExample.CountableDeletion.cardinality TopologyByExample.CountableDeletion.Moore.cardinality)'
---
The space has [cardinality $\aleph_1$](../../families/countable-deletions/values/cardinality-aleph-one.md). Thus
its cardinality is $\mathfrak c$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
