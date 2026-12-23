---
name: Free topological group on the unit interval
aliases: ['$F([0,1])$']
construction:
  operator: free-topological-group
  args: [unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FreeTopGroup unitInterval
  module: TopologyByExample.Theorems.FreeLindelof
forms:
  subject: the free topological group on the unit interval
---
## Definition

Write $F([0,1])$ for the
[free topological group](../../operators/free-topological-group.md) on the
[unit interval](../unit-interval/index.md).
Its elements are reduced words in points of the space and their
formal inverses. The empty word is the identity.

## Description

The interval is compact. The group $F([0,1])$ is therefore
[$\sigma$-compact](../../theorems/free-topological-group-sigma-compact.md).
Indeed all products of a fixed number of generators with prescribed signs form a compact
image of a finite cube. The group is also
[paracompact and normal](../../theorems/generated-group-lindelof-powers.md),
since every finite power of the interval is compact.
