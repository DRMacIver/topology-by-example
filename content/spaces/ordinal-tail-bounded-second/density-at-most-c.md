---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalTail.second_density_ch
    lean_proof: 'TopologyByExample.OrdinalTail.second_density_ch TopologyByExample.OrdinalTail.second_top_size'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalTail.second_density_not_ch
    lean_proof: 'TopologyByExample.OrdinalTail.second_density_not_ch TopologyByExample.OrdinalTail.second_top_size'
---
The [density](../../families/ordinal-tail-groups/results/size.md)
is $\aleph_2$, so it is at most $\mathfrak c$ precisely when
the [continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
