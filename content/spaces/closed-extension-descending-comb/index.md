---
name: Closed extension of the descending comb
construction:
  operator: closed-extension
  args: [descending-comb]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedExtension TopologyByExample.DescendingComb"
  module: TopologyByExample.Theorems.OpenExtensionProductGroup
forms:
  subject: the closed extension of the descending comb
---
## Definition

Take the [closed extension](../../operators/closed-extension.md) of the
[descending comb](../descending-comb/index.md).
The extra point belongs to every nonempty open set and is itself open.
