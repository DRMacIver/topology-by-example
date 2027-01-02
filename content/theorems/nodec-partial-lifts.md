---
name: 'Partial lifts for nodec spaces'
kind: implication
hypotheses: [nodec]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.LiftedGroups.of_free
lean_proof: >-
  TopologyByExample.LiftedGroups.of_free (TopologyByExample.NodecSpace.free_fundamentalGroup h1)
---
## Statement

The fundamental groups of a [nodec](../properties/nodec.md) space
admit [partial lifts](../properties/partial-lifts.md).

## Proof

These groups are [free](nodec-free-fundamental-groups.md).
Every subgroup of a free group is free by Nielsen–Schreier, so the
[local freeness criterion](partial-lifts-locally-free.md) applies. $\blacksquare$
