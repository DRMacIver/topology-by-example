---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.WideDiscrete.beta_first
    lean_proof: '(TopologyByExample.WideDiscrete.beta_first (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first).mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.WideDiscrete.beta_first
    lean_proof: 'fun h ↦ mt (TopologyByExample.WideDiscrete.beta_first (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first).mp h'
---
The [criterion for copies of $\beta\mathbb N$](../../theorems/power-copy-beta-nat.md)
requires $\aleph_1\ge\mathfrak c$, which is equivalent to the
[continuum hypothesis](../../axioms/ch.md). $\blacksquare$
