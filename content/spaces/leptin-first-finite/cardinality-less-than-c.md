---
value: independent
cases:
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.Leptin.first_finite_size
    lean_proof: 'fun h e ↦ e.ne ((TopologyByExample.Leptin.first_finite_size (J := Unit) TopologyByExample.Leptin.omega_size).trans h.symm)'
  - axioms: [~ch]
    value: true
    status: lean
    lean: TopologyByExample.Leptin.first_finite_size
    lean_proof: 'fun h ↦ lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm h) |> (TopologyByExample.Leptin.first_finite_size (J := Unit) TopologyByExample.Leptin.omega_size).trans_lt'
---
The [cardinality](../../families/leptin-powers/values/finite-size.md)
is $\aleph_1$. Hence it is strictly less than $\mathfrak c$ precisely when the
[continuum hypothesis](../../axioms/ch.md) fails. $\blacksquare$
