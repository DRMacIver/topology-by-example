---
name: Regular hereditarily Lindelöf spaces are hereditarily paracompact
kind: implication
hypotheses:
- hereditarily-lindelof
- regular
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.CompactHausdorff.hereditarilyLindelof_regular_hereditarilyParacompact
---
## Statement

Every [regular](../properties/regular.md) [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space is [hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Every subspace is regular and Lindelöf, hence paracompact. $\blacksquare$
