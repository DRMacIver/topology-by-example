---
value: independent
cases:
  - axioms: [~bounding-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.WideDiscrete.at_first
    lean_proof: '(TopologyByExample.WideDiscrete.at_first (I := TopologyByExample.WideDiscrete.First) (X := ℚ) .three TopologyByExample.WideDiscrete.mk_first).mpr'
  - axioms: [bounding-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.WideDiscrete.at_first
    lean_proof: 'fun h ↦ mt (TopologyByExample.WideDiscrete.at_first (I := TopologyByExample.WideDiscrete.First) (X := ℚ) .three TopologyByExample.WideDiscrete.mk_first).mp (not_not.mpr h)'
---
The [criterion for powers](../../theorems/power-alpha-properties.md)
gives this property exactly for $\aleph_1<\mathfrak b$.
The [bounding number](../../axioms/bounding-number-aleph-one.md)
is at least $\aleph_1$. $\blacksquare$
