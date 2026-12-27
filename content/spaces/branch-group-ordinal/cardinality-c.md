---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinBranch.first_size
    lean_proof: 'fun h ↦ (TopologyByExample.ThinBranch.first_size TopologyByExample.RankedP.omega_card TopologyByExample.ThinBranch.ordinals_thin).trans h.symm'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinBranch.first_size
    lean_proof: 'fun h e ↦ h (e.symm.trans (TopologyByExample.ThinBranch.first_size TopologyByExample.RankedP.omega_card TopologyByExample.ThinBranch.ordinals_thin))'
---
The [cardinality](../../families/branch-groups/values/first-size.md)
is $\aleph_1$. Hence it is equal to $\mathfrak c$ precisely when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
