---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.RankedTrace.size
    lean_proof: 'fun h ↦ (TopologyByExample.RankedTrace.size (r := (TopologyByExample.RankedTrace.Graded.forget TopologyByExample.RankedTrace.reverseGrade))).trans h'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.RankedTrace.size
    lean_proof: 'fun h e ↦ h ((TopologyByExample.RankedTrace.size (r := (TopologyByExample.RankedTrace.Graded.forget TopologyByExample.RankedTrace.reverseGrade))).symm.trans e)'
---
The [cardinality](../../families/ranked-analytic-traces/values/cardinality-c.md)
is $\mathfrak c$, so it is $\aleph_1$ precisely under the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
