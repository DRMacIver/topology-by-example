---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.WeakProduct.Switch.continuum
    lean_proof: 'fun h ↦ (TopologyByExample.WeakProduct.Switch.continuum (G := TopologyByExample.WeakProduct.Switch.Line) (L := TopologyByExample.WeakProduct.Switch.naturals) Cardinal.mk_real).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.WeakProduct.Switch.continuum
    lean_proof: 'fun h e ↦ h ((TopologyByExample.WeakProduct.Switch.continuum (G := TopologyByExample.WeakProduct.Switch.Line) (L := TopologyByExample.WeakProduct.Switch.naturals) Cardinal.mk_real).symm.trans e)'
---
The [cardinality](../../families/mixed-weak-powers/values/cardinality.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
