---
name: Closed extension of the Stone–Čech compactification of the natural numbers
construction:
  operator: closed-extension
  args: [stone-cech-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedExtension (Ultrafilter ℕ)"
  module: TopologyByExample.Theorems.OpenExtensionProductGroup
forms:
  subject: the closed extension of the Stone–Čech compactification of the natural numbers
---
## Definition

Take the [closed extension](../../operators/closed-extension.md) of the
[Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md).
The extra point belongs to every nonempty open set and is itself open.
