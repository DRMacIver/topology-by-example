---
name: Lindelöf spaces are weakly Lindelöf
kind: implication
hypotheses: [lindelof]
conclusion: weakly-lindelof
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.of_lindelof
cross_ids:
  pi-base: [T000128]
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space is
[weakly Lindelöf](../properties/weakly-lindelof.md).

## Proof

Given an open cover, take a countable subcover. Its union is the whole
space, which is dense in itself. $\blacksquare$
