---
value: independent
cases:
  - axioms: [bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.ThinHurewicz.size_aleph_one
    lean_proof: TopologyByExample.ThinHurewicz.size_aleph_one.mpr
  - axioms: [~bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.ThinHurewicz.size_aleph_one
    lean_proof: 'fun h e ↦ h (TopologyByExample.ThinHurewicz.size_aleph_one.mp e)'
---
By construction this is equivalent to
[$\mathfrak b=\aleph_1$](../../axioms/bounding-number-aleph-one.md).
$\blacksquare$
