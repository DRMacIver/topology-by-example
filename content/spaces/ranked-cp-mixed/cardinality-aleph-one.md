---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.IdealPoint.Ranked.function_sizes
    lean_proof: 'fun h ↦ (TopologyByExample.IdealPoint.Ranked.function_sizes TopologyByExample.IdealPoint.Ranked.Mixed).1.trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.IdealPoint.Ranked.function_sizes
    lean_proof: 'fun h e ↦ h ((TopologyByExample.IdealPoint.Ranked.function_sizes TopologyByExample.IdealPoint.Ranked.Mixed).1.symm.trans e)'
---
The [cardinality](../../families/ranked-ideal-functions/results/size.md)
is $\mathfrak c$. Thus it equals $\aleph_1$ exactly under the continuum
hypothesis. $\blacksquare$
