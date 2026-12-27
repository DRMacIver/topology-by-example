---
property: lindelof
value: true
when: [continuous, lindelof]
status: lean
lean: TopologyByExample.RankedTrace.lindelof_iff
lean_proof: '(TopologyByExample.RankedTrace.lindelof_iff h_continuous).mpr h_lindelof'
---
Apply the [Lindelöf criterion](../results/covers.md) to $X$. $\blacksquare$
