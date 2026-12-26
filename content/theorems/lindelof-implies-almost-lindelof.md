---
name: Lindelöf spaces are almost Lindelöf
kind: implication
hypotheses: [lindelof]
conclusion: almost-lindelof
status: lean
lean: TopologyByExample.AlmostLindelofSpace.of_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space is
[almost Lindelöf](../properties/almost-lindelof.md).

## Proof

Choose a countable subcover. Replacing each of its members by its closure preserves the covering property. $\blacksquare$
