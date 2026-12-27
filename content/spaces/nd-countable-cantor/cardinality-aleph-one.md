---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinDeletion.cantor_model_size
    lean_proof: 'fun h ↦ (TopologyByExample.ThinDeletion.cantor_model_size (κ := Cardinal.aleph0)).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinDeletion.cantor_model_size
    lean_proof: 'fun h e ↦ h ((TopologyByExample.ThinDeletion.cantor_model_size (κ := Cardinal.aleph0)).symm.trans e)'
---
The [cardinality](../../families/nowhere-dense-deletions/values/cardinality-c.md)
is $\mathfrak c$, so it equals $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
