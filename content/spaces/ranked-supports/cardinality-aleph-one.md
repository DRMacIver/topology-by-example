---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.RankedSupports.cardinality
    lean_proof: 'fun h ↦ TopologyByExample.RankedSupports.cardinality.trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.RankedSupports.cardinality
    lean_proof: 'fun h e ↦ h (TopologyByExample.RankedSupports.cardinality.symm.trans e)'
---
The [cardinality](cardinality-c.md) is $\mathfrak c$ and so
equals $\aleph_1$ precisely under the [continuum hypothesis](../../axioms/ch.md).
$\blacksquare$
