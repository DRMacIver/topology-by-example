---
name: Private extension of the Kirch space
construction:
  operator: private-extension
  args: [kirch-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.KirchSpace
  module: TopologyByExample.Spaces.KirchPrivateTree
forms:
  subject: the private extension of the Kirch space
---
## Definition

Take the [private extension](../../operators/private-extension.md)
of the [Kirch space](../kirch-space/index.md). Each positive integer
has two new isolated leaves. The basic neighbourhoods of an integer
consist of a basic progression together with the leaves over it.
