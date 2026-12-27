---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalTail.first_size
    lean_proof: 'fun h ↦ (TopologyByExample.OrdinalTail.first_size TopologyByExample.OrdinalTail.first_top_size).trans h.symm'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalTail.first_size
    lean_proof: 'fun h e ↦ h (e.symm.trans (TopologyByExample.OrdinalTail.first_size TopologyByExample.OrdinalTail.first_top_size))'
---
The [cardinality](../../families/ordinal-tail-groups/values/first-size.md)
is $\aleph_1$, so equality with $\mathfrak c$ is equivalent to
the [continuum hypothesis](../../axioms/ch.md). $\blacksquare$
