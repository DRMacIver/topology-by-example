---
value: false
status: lean
lean: TopologyByExample.WideDiscrete.not_finite_dim
lean_proof: 'TopologyByExample.WideDiscrete.not_finite_dim (by rw [Cardinal.mk_set, Cardinal.mk_unitInterval]; exact (Cardinal.cantor _).le) TopologyByExample.WideDiscrete.noncompact'
---
The power contains a closed copy of the continuum power of the discrete naturals.
Apply the [power obstruction](../../families/noncompact-powers/values/not-finite-dimensional.md). $\blacksquare$
