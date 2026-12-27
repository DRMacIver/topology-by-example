---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalTail.first_size
    lean_proof: 'fun h e ↦ e.ne ((TopologyByExample.OrdinalTail.first_size TopologyByExample.OrdinalTail.first_top_size).trans h.symm)'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalTail.first_size
    lean_proof: 'fun h ↦ lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm h) |> (TopologyByExample.OrdinalTail.first_size TopologyByExample.OrdinalTail.first_top_size).trans_lt'
---
The [cardinality](../../families/ordinal-tail-groups/values/first-size.md)
is $\aleph_1$, strictly less than $\mathfrak c$ precisely when
the [continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
