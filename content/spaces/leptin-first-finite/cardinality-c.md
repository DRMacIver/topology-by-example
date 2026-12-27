---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.Leptin.first_finite_size
    lean_proof: 'fun h ↦ (TopologyByExample.Leptin.first_finite_size (J := Unit) TopologyByExample.Leptin.omega_size).trans h.symm'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.Leptin.first_finite_size
    lean_proof: 'fun h e ↦ h (e.symm.trans (TopologyByExample.Leptin.first_finite_size (J := Unit) TopologyByExample.Leptin.omega_size))'
---
The [cardinality](../../families/leptin-powers/values/finite-size.md)
is $\aleph_1$. Hence it is equal to $\mathfrak c$ precisely when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
