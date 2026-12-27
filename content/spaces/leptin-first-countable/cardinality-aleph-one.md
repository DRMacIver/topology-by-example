---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.Leptin.first_infinite_size
    lean_proof: 'fun h ↦ (TopologyByExample.Leptin.first_infinite_size (J := ℕ) TopologyByExample.Leptin.omega_size).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.Leptin.first_infinite_size
    lean_proof: 'fun h e ↦ h ((TopologyByExample.Leptin.first_infinite_size (J := ℕ) TopologyByExample.Leptin.omega_size).symm.trans e)'
---
The [cardinality](../../families/leptin-powers/values/countable-size.md)
is $\mathfrak c$, so it equals $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
