---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.LeftDeletion.Line.cardinality
    lean_proof: 'fun h ↦ (TopologyByExample.LeftDeletion.Line.cardinality TopologyByExample.LeftDeletion.countable).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.LeftDeletion.Line.cardinality
    lean_proof: 'fun h e ↦ h ((TopologyByExample.LeftDeletion.Line.cardinality TopologyByExample.LeftDeletion.countable).symm.trans e)'
---
The [cardinality](../../families/left-deletion-lines/values/cardinality-c.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
