---
name: Free abelian topological group on the unit interval
aliases: ['$A([0,1])$']
construction:
  operator: free-abelian-topological-group
  args: [unit-interval]
lean:
  type: TopologyByExample.FreeAbelianTopGroup unitInterval
  module: TopologyByExample.Theorems.FreeLindelof
forms:
  subject: the free abelian topological group on the unit interval
---
## Definition

Write $A([0,1])$ for the
[free abelian topological group](../../operators/free-abelian-topological-group.md) on the
[unit interval](../unit-interval/index.md).
Its elements are formal sums of finitely many points with integer
coefficients. The empty sum is the identity.

## Description

The interval is compact. The group $A([0,1])$ is therefore
[$\sigma$-compact](../../theorems/free-abelian-topological-group-sigma-compact.md).
Indeed all products of a fixed number of generators with prescribed signs form a compact
image of a finite cube. The group is also
[paracompact and normal](../../theorems/generated-group-lindelof-powers.md),
since every finite power of the interval is compact.
