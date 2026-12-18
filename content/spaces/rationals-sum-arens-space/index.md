---
name: Disjoint sum of the rationals and Arens space
construction:
  operator: sum
  args: [rationals, arens-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: ℚ ⊕ TopologyByExample.ArensSpace
  module: TopologyByExample.Spaces.DispersionWedges
forms:
  subject: the disjoint sum of the rationals and Arens space
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of the
[rationals](../rationals/index.md) and [Arens space](../arens-space/index.md).
A set is open precisely when its trace on each summand is open there.
