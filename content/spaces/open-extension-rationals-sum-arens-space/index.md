---
name: Open extension of the disjoint sum of the rationals and Arens space
construction:
  operator: open-extension
  args: [rationals-sum-arens-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension (ℚ ⊕ TopologyByExample.ArensSpace)
  module: TopologyByExample.Spaces.DispersionWedges
forms:
  subject: the open extension of the disjoint sum of the rationals and Arens space
---
## Definition

Form the [open extension](../../operators/open-extension.md) of the
[disjoint sum of the rationals and Arens space](../rationals-sum-arens-space/index.md).
The open sets of the sum remain open. The only neighbourhood of the
new point is the whole extension.
