---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.OrdinalTail.middle_closed_ch
    lean_proof: 'TopologyByExample.OrdinalTail.middle_closed_ch TopologyByExample.OrdinalTail.middle_first'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.OrdinalTail.middle_closed_not_ch
    lean_proof: 'TopologyByExample.OrdinalTail.middle_closed_not_ch TopologyByExample.OrdinalTail.middle_first'
---
There is a [closed discrete set of size $\aleph_1$](../../families/ordinal-tail-groups/results/extent.md).
No larger one exists since a closed discrete set has size
bounded by the [Lindelöf degree](../../families/ordinal-tail-groups/results/degree.md),
which is $\aleph_1$. Indeed, use a cover by open sets each
meeting it in at most one point. Thus the required set exists
exactly under the [continuum hypothesis](../../axioms/ch.md). $\blacksquare$
