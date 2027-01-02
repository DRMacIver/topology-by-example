---
name: "Hereditarily separable, Hereditarily paracompact implies Hereditarily Lindel\u00f6f"
kind: implication
hypotheses: [hereditarily-separable, hereditarily-paracompact]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) space is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

A [hereditarily separable space is separable](hereditarily-separable-implies-separable.md), and
every
[separable hereditarily paracompact space is hereditarily Lindelöf](separable-hereditarily-paracompact-implies-hereditarily-lindelof.md).
$\blacksquare$
