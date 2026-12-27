---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.WideDiscrete.first_le
    lean_proof: '(TopologyByExample.WideDiscrete.first_le (I := TopologyByExample.WideDiscrete.First) (X := ℚ) TopologyByExample.WideDiscrete.mk_first).mpr'
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.WideDiscrete.first_le
    lean_proof: 'fun h ↦ mt (TopologyByExample.WideDiscrete.first_le (I := TopologyByExample.WideDiscrete.First) (X := ℚ) TopologyByExample.WideDiscrete.mk_first).mp h'
---
The [cardinality](../../families/noncompact-powers/results/size.md)
is $2^{\aleph_1}\ge\mathfrak c$. Thus the condition is equivalent
to [$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
