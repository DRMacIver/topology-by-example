---
value: false
status: lean
lean: TopologyByExample.WideDiscrete.no_kernel
lean_proof: 'by have : Uncountable unitInterval := Cardinal.aleph0_lt_mk_iff.mp (Cardinal.aleph0_lt_continuum.trans_eq Cardinal.mk_unitInterval.symm); exact TopologyByExample.WideDiscrete.no_kernel'
---
As in the [general power argument](../../families/noncompact-powers/values/not-van-douwen-d-space.md),
a noncompact factor rules out the D-property. $\blacksquare$
