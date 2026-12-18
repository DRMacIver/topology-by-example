---
name: Open extension of Arens space
construction:
  operator: open-extension
  args: [arens-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension TopologyByExample.ArensSpace
  module: TopologyByExample.Spaces.DispersionWedges
forms:
  subject: the open extension of Arens space
---
## Definition

Take the [open extension](../../operators/open-extension.md) of
[Arens space](../arens-space/index.md). Its open sets are the open
sets of Arens space together with the entire extension.
