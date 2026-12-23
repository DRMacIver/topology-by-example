---
name: 'Ordinal fan'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "(isEmpty_or_nonempty _).resolve_left fun _ ↦ TopologyByExample.OrdinalFan.not_t2Space inferInstance"}
lean:
  type: TopologyByExample.OrdinalFan
  module: TopologyByExample.Spaces.OrdinalFan
forms:
  subject: 'the ordinal fan'
---
## Definition

In [Vaughan’s space](../vaughan-space/index.md) collapse $H$ and $K$ separately to two distinct points, with the quotient topology. Write $p,q$ for these points. Leave each grid point $(\alpha,i)$ unchanged.

## Description

The two points [cannot be separated](t2.md), but every compact subset lies in a bounded part of the grid together with the two points. This gives the [KC square property](kc-square.md).
