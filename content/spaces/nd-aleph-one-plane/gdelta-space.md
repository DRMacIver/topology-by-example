---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinDeletion.at_aleph_one
    lean_proof: '(TopologyByExample.ThinDeletion.at_aleph_one (X := ℝ × ℝ)).2.2.1.mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinDeletion.at_aleph_one
    lean_proof: 'fun h e ↦ h ((TopologyByExample.ThinDeletion.at_aleph_one (X := ℝ × ℝ)).2.2.1.mp e)'
---
The $G_\delta$ property holds
[exactly when](../../families/nowhere-dense-deletions/results/aleph-one.md)
$\mathfrak c\le\aleph_1$, which is equivalent to the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
