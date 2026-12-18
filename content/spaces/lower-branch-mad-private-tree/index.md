---
name: Product of the private lower Vietoris space on binary branches and the binary prefix tree
construction:
  operator: product
  args: [lower-branch-mad-private, binary-prefix]
lean:
  type: TopologyByExample.PrivateExtension (TopologyByExample.FiniteLower TopologyByExample.BranchMAD.Space) × TopologyByExample.BinaryPrefix
  module: TopologyByExample.Spaces.PrivateFiniteLower
forms:
  subject: the product of the private lower Vietoris space on binary branches and the binary prefix tree
---
## Definition

Take the [product](../../operators/product.md) of the
[private extension of the lower Vietoris hyperspace](../lower-branch-mad-private/index.md)
and the [binary prefix tree](../binary-prefix/index.md).
