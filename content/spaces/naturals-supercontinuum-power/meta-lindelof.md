---
value: false
status: lean
lean: TopologyByExample.WideDiscrete.not_meta
lean_proof: 'by have := TopologyByExample.WideDiscrete.uncountable_interval_sets; exact TopologyByExample.WideDiscrete.not_meta TopologyByExample.WideDiscrete.noncompact'
---
The first uncountable power is a closed separable subspace that fails to be Lindelöf.
Apply the [power obstruction](../../families/noncompact-powers/values/not-meta-lindelof.md). $\blacksquare$
