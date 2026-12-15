---
name: 'Door spaces have torsion-free fundamental groups'
kind: implication
hypotheses: [door]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DoorSpace.torsionFreeFundamentalGroup
---
## Statement

Every [door space](../properties/door.md) has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

All [positive homotopy groups vanish](door-positive-homotopy-groups.md).
In particular, no fundamental group has a nonidentity element of finite order. $\blacksquare$
