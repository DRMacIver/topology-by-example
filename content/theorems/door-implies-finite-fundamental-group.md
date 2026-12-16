---
name: 'Door spaces have finite fundamental groups'
kind: implication
hypotheses: [door]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DoorSpace.finiteFundamentalGroup
---
## Statement

Every [door space](../properties/door.md) has
[finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

All [positive homotopy groups vanish](door-positive-homotopy-groups.md).
Both finiteness and triviality are understood at every base point. $\blacksquare$
