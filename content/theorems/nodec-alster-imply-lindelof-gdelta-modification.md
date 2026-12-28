---
name: Alster nodec spaces have Lindelöf $G_\delta$ modification
kind: implication
hypotheses: [nodec, alster]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.NodecSpace.lindelofGDelta
---
## Statement

Every [Alster](../properties/alster.md) [nodec](../properties/nodec.md)
space has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Given a cover by $G_\delta$ sets, [each compact subset](nodec-gdelta-covers-compact.md)
is covered by a countable subfamily. The
[compact subset test](alster-compact-subset-test-gdelta.md) for Alster spaces
gives a countable subcover of the whole space. Apply the
[subcover criterion](lindelof-gdelta-modification-covers.md).
$\blacksquare$
