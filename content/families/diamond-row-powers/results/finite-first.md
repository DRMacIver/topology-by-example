---
name: 'First countable subspaces of finite powers'
order: 9
status: lean
lean: TopologyByExample.DiamondRows.Construction.finite_first
when: [finite]
---
## Statement

Every first countable subspace of a finite power of $X_C$ is countable.

## Proof

The subspace is [Lindelöf](../values/hereditarily-lindelof.md).
Apply the [countable image theorem](small-images.md) to each projection
to $X_C$. The subspace lies in a finite product of countable sets.
$\blacksquare$
