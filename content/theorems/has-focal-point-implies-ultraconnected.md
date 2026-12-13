---
name: Every space with a focal point is ultraconnected
kind: implication
hypotheses: [has-focal-point]
conclusion: ultraconnected
cross_ids:
  pi-base: [T000598]
status: lean
lean: TopologyByExample.HasFocalPoint.ultraconnected
---
## Statement

Every space with a focal point is ultraconnected.

## Proof

The closure of every singleton contains the focal point, so any two such closures meet. $\blacksquare$
