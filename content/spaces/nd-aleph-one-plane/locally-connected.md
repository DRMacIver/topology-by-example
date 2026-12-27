---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinDeletion.plane_local_one
    lean_proof: 'fun h e ↦ TopologyByExample.ThinDeletion.plane_local_one.mp e h'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinDeletion.plane_local_one
    lean_proof: 'TopologyByExample.ThinDeletion.plane_local_one.mpr'
---
*Under the [continuum hypothesis](../../axioms/ch.md).* Every
nowhere dense set can be deleted, so the
[frontier obstruction](../../families/nowhere-dense-deletions/values/not-locally-connected.md)
applies.

*When the continuum hypothesis fails.* Each allowed deletion
has size below $\mathfrak c$. The
[connected rectangles](../../families/nowhere-dense-deletions/values/locally-connected.md)
supply a neighbourhood base. $\blacksquare$
