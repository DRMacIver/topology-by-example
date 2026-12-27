---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.IdealPoint.Ranked.cardinality
    lean_proof: 'fun h ↦ (TopologyByExample.IdealPoint.Ranked.cardinality).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.IdealPoint.Ranked.cardinality
    lean_proof: 'fun h e ↦ h ((TopologyByExample.IdealPoint.Ranked.cardinality).symm.trans e)'
---
The [cardinality](../../families/ideal-point-spaces/values/cardinality-c.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
