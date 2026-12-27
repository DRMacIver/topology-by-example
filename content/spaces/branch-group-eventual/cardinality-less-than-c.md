---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinBranch.first_size
    lean_proof: 'fun h e ↦ e.ne ((TopologyByExample.ThinBranch.first_size TopologyByExample.RankedP.omega_card (TopologyByExample.ThinBranch.Listed.thin (TopologyByExample.ThinBranch.eventual_listed TopologyByExample.OmegaOne))).trans h.symm)'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinBranch.first_size
    lean_proof: 'fun h ↦ lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm h) |> (TopologyByExample.ThinBranch.first_size TopologyByExample.RankedP.omega_card (TopologyByExample.ThinBranch.Listed.thin (TopologyByExample.ThinBranch.eventual_listed TopologyByExample.OmegaOne))).trans_lt'
---
The [cardinality](../../families/branch-groups/values/first-size.md)
is $\aleph_1$. Hence it is strictly less than $\mathfrak c$ precisely when the
[continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
