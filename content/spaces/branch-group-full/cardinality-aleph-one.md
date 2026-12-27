---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinBranch.full_size
    lean_proof: 'fun h ↦ (TopologyByExample.ThinBranch.full_size TopologyByExample.RankedP.omega_card rfl).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinBranch.full_size
    lean_proof: 'fun h e ↦ h ((TopologyByExample.ThinBranch.full_size TopologyByExample.RankedP.omega_card rfl).symm.trans e)'
---
The [cardinality](../../families/branch-groups/values/full-size.md)
is $\mathfrak c$, so it equals $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
