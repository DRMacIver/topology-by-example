---
name: Two dense singletons and two closed points
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoDenseSingletons.Space
  module: TopologyByExample.Spaces.TwoDenseSingletons
forms:
  subject: the space with two dense singletons and two closed points
---
## Definition

Take four points $g_0,g_1,c_0,c_1$. The open sets are the empty set
and all sets containing both $g_0$ and $g_1$.

## Description

There are [generic points](has-generic-point.md),
[closed points](has-closed-point.md) and a
[homeomorphism without fixed points](homeomorphism-fixed-point-property.md).
These three features together
[require at least four points](../../theorems/moving-generic-and-closed-points.md).
