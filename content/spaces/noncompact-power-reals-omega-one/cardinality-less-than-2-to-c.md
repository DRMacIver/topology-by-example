---
value: independent
cases:
  - axioms: [continuum-power-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.WideDiscrete.first_less
    lean_proof: 'TopologyByExample.WideDiscrete.first_less (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first'
  - axioms: [ch]
    value: false
    status: lean
    lean: TopologyByExample.WideDiscrete.first_ch
    lean_proof: 'fun h ↦ (TopologyByExample.WideDiscrete.first_ch (I := TopologyByExample.WideDiscrete.First) (X := ℝ) TopologyByExample.WideDiscrete.mk_first h).ge.not_gt'
---
The [cardinality](../../families/noncompact-powers/results/size.md)
is $2^{\aleph_1}$. Under [CH](../../axioms/ch.md) this equals
$2^{\mathfrak c}$. Under
[$2^{\aleph_1}=\mathfrak c$](../../axioms/continuum-power-aleph-one.md)
it is strictly smaller than $2^{\mathfrak c}$. $\blacksquare$
