---
property: countably-paracompact
value: false
when: [large]
status: lean
lean: TopologyByExample.PrueferFunction.not_countably_paracompact
lean_proof: 'TopologyByExample.PrueferFunction.not_countably_paracompact A h_large'
---
By the [countable chain condition](ccc.md), the group is
[weakly Lindelöf](../../../theorems/countable-chain-condition-implies-weakly-lindelof.md).
At [weight $\mathfrak c$](weight.md) the [closed discrete family](large-closed-discrete.md)
of size $\mathfrak c$ contradicts the
[bound for countably paracompact spaces](../../../theorems/weakly-lindelof-small-weight-countably-paracompact-extent.md). $\blacksquare$
