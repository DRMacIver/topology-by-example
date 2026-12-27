---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.ThinDeletion.cover_one
    lean_proof: '(TopologyByExample.ThinDeletion.cover_one (X := ℝ × ℝ)).1.mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.ThinDeletion.cover_one
    lean_proof: 'fun h e ↦ h ((TopologyByExample.ThinDeletion.cover_one (X := ℝ × ℝ)).1.mp e)'
---
Countable metacompactness holds
[exactly when](../../families/nowhere-dense-deletions/results/cover-one.md)
$\mathfrak c\le\aleph_1$, which is equivalent to the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
