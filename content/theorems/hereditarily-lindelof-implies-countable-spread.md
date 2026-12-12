---
name: Hereditarily Lindelöf spaces have countable spread
kind: implication
hypotheses: [hereditarily-lindelof]
conclusion: countable-spread
status: lean
lean: TopologyByExample.countableSpread_of_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space has
[countable spread](../properties/countable-spread.md).

## Proof

Cover a discrete subspace by its open singletons. It is Lindelöf, so
countably many of these singletons cover it. $\blacksquare$
