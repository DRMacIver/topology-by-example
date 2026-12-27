---
name: "Hereditarily Lindelöf spaces are almost hereditarily Lindelöf"
kind: implication
hypotheses: [hereditarily-lindelof]
conclusion: almost-hereditarily-lindelof
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.of_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space is [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md).

## Proof

The union of a family of open sets is a Lindelöf subspace. Select
countably many members covering that union. Their closures still cover it. $\blacksquare$
