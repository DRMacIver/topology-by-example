---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinBranch.first_size
    lean_proof: 'fun h ↦ (TopologyByExample.ThinBranch.first_size TopologyByExample.RankedP.omega_card (TopologyByExample.ThinBranch.Listed.thin (TopologyByExample.ThinBranch.eventual_listed TopologyByExample.OmegaOne))).trans h.symm'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinBranch.first_size
    lean_proof: 'fun h e ↦ h (e.symm.trans (TopologyByExample.ThinBranch.first_size TopologyByExample.RankedP.omega_card (TopologyByExample.ThinBranch.Listed.thin (TopologyByExample.ThinBranch.eventual_listed TopologyByExample.OmegaOne))))'
---
The [cardinality](../../families/branch-groups/values/first-size.md)
is $\aleph_1$. Hence it is equal to $\mathfrak c$ precisely when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
