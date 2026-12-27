---
value: independent
cases:
  - axioms: [ch]
    value: true
    status: lean
    lean: TopologyByExample.WideDiscrete.discrete_first
    lean_proof: '(TopologyByExample.WideDiscrete.discrete_first (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first TopologyByExample.WideDiscrete.noncompact).mpr'
  - axioms: [~ch]
    value: false
    status: lean
    lean: TopologyByExample.WideDiscrete.discrete_first
    lean_proof: 'fun h ↦ mt (TopologyByExample.WideDiscrete.discrete_first (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first TopologyByExample.WideDiscrete.noncompact).mp h'
---
There is a [closed discrete set of cardinality $\aleph_1$](../../families/noncompact-powers/results/extent.md),
and the [spread](../../families/noncompact-powers/results/spread.md)
is $\aleph_1$. Thus there is such a set of size continuum exactly
under the [continuum hypothesis](../../axioms/ch.md). $\blacksquare$
