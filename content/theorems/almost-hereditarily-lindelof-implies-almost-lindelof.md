---
name: "An application to open covers"
kind: implication
hypotheses: [almost-hereditarily-lindelof]
conclusion: almost-lindelof
status: lean
lean: TopologyByExample.AlmostHereditarilyLindelof.almostLindelof
---
## Statement

Every [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md) space is [almost Lindelöf](../properties/almost-lindelof.md).

## Proof

Apply the selection property to a family of open sets whose union is
the whole space. $\blacksquare$
