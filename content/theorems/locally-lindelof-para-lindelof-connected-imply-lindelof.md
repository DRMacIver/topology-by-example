---
name: 'Connected locally Lindelöf para-Lindelöf spaces'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, connected]
conclusion: lindelof
status: lean
lean: TopologyByExample.LocallyLindelofSpace.lindelof_of_connected
---
## Statement

Every [connected](../properties/connected.md)
[locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

In a [partition into clopen Lindelöf pieces](locally-lindelof-para-lindelof-clopen-partition.md)
there is at most one nonempty piece by connectedness. $\blacksquare$
