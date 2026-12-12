---
name: Every almost discrete space is a door space
kind: implication
hypotheses:
- almost-discrete
conclusion: door
status: lean
lean: TopologyByExample.DoorSpace.of_almostDiscrete
cross_ids:
  pi-base:
  - T000572
---
## Statement

Every almost discrete space is a door space.

## Proof

For any set, either the set or its complement avoids the unique nonisolated point. The side avoiding it is a union of open singletons. $\blacksquare$
