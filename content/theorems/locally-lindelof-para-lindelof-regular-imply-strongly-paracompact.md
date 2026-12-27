---
name: 'Strong paracompactness from Lindelöf neighbourhoods'
kind: implication
hypotheses: [locally-lindelof, para-lindelof, regular]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.LocallyLindelofSpace.strong
---
## Statement

Every [regular](../properties/regular.md)
[locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Take a [partition into clopen Lindelöf pieces](locally-lindelof-para-lindelof-clopen-partition.md).
Each piece is regular and Lindelöf, hence
[strongly paracompact](regular-lindelof-implies-strongly-paracompact.md).
Apply the [open partition theorem](open-partition-strongly-paracompact.md). $\blacksquare$
