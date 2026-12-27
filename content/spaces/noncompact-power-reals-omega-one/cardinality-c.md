---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.WideDiscrete.card_first
    lean_proof: 'fun h ↦ (TopologyByExample.WideDiscrete.card_first (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first).trans h'
  - axioms: [~continuum-power-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.WideDiscrete.card_first
    lean_proof: 'fun h he ↦ h ((TopologyByExample.WideDiscrete.card_first (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first).symm.trans he)'
---
The [cardinality](../../families/noncompact-powers/results/size.md)
is $2^{\aleph_1}\ge\mathfrak c$. Thus the condition is equivalent
to [$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md). $\blacksquare$
