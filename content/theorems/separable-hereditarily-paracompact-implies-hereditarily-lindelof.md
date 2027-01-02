---
name: "Separable, Hereditarily paracompact implies Hereditarily Lindel\u00f6f"
kind: implication
hypotheses: [separable, hereditarily-paracompact]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact
---
## Statement

Every [separable](../properties/separable.md) [hereditarily paracompact](../properties/hereditarily-paracompact.md) space is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

A [separable space satisfies the countable chain condition](separable-implies-countable-chain-condition.md),
and every
[hereditarily paracompact space satisfying the countable chain condition is hereditarily Lindelöf](ccc-hereditarily-paracompact-implies-hereditarily-lindelof.md).
$\blacksquare$
