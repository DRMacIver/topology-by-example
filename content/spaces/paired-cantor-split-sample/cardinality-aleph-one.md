---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.TwinPatches.Carrier.cardinality
    lean_proof: 'fun h ↦ (TopologyByExample.TwinPatches.Carrier.cardinality TopologyByExample.TwinPatches.separatedSample).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.TwinPatches.Carrier.cardinality
    lean_proof: 'fun h e ↦ h ((TopologyByExample.TwinPatches.Carrier.cardinality TopologyByExample.TwinPatches.separatedSample).symm.trans e)'
---
The [cardinality](../../families/paired-cantor-patches/values/cardinality-c.md) is $\mathfrak c$.
Thus it equals $\aleph_1$ exactly when the
[continuum hypothesis](../../axioms/ch.md) holds. $\blacksquare$
