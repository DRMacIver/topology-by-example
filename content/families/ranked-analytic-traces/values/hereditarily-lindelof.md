---
property: hereditarily-lindelof
value: true
when: [continuous, hl]
status: lean
lean: TopologyByExample.RankedTrace.hl_iff
lean_proof: '(TopologyByExample.RankedTrace.hl_iff h_continuous).mpr h_hl'
---
Apply the [hereditary Lindelöf criterion](../results/hereditary-covers.md)
to $X$. $\blacksquare$
