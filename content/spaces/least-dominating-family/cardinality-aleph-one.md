---
value: independent
cases:
  - axioms: [dominating-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.LeastDominating.size_aleph_one
    lean_proof: TopologyByExample.LeastDominating.size_aleph_one.mpr
  - axioms: [~dominating-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.LeastDominating.size_aleph_one
    lean_proof: 'fun h e ↦ h (TopologyByExample.LeastDominating.size_aleph_one.mp e)'
---
By the choice of the family, its cardinality is
[the dominating number](../../axioms/dominating-number-aleph-one.md).
$\blacksquare$
