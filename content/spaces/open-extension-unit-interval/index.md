---
name: Open extension of the unit interval
construction:
  operator: open-extension
  args: [unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OpenExtension unitInterval"
  module: TopologyByExample.Theorems.OpenExtensionProductGroup
forms:
  subject: the open extension of the unit interval
---
## Definition

Take the [open extension](../../operators/open-extension.md) of the
[unit interval](../unit-interval/index.md). The whole space is the only
neighbourhood of the extra point.
