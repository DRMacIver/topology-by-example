---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.CDHBernstein.Bernstein.card
    lean_proof: 'fun h ↦ (TopologyByExample.CDHBernstein.Bernstein.card (TopologyByExample.BernsteinGroup.unmatched (ℝ × ℝ)).property).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.CDHBernstein.Bernstein.card
    lean_proof: 'fun h e ↦ h ((TopologyByExample.CDHBernstein.Bernstein.card (TopologyByExample.BernsteinGroup.unmatched (ℝ × ℝ)).property).symm.trans e)'
---
The [cardinality](../../families/bernstein-colors/values/cardinality-c.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
