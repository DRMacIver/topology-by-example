---
name: Product of the private lower Vietoris example with the binary prefix tree
construction:
  operator: product
  args: [lower-mad-private, binary-prefix]
lean:
  type: TopologyByExample.PrivateExtension (TopologyByExample.FiniteLower TopologyByExample.NoetherianMAD.Space) × TopologyByExample.BinaryPrefix
  module: TopologyByExample.Spaces.PrivateFiniteLower
forms:
  subject: the product of the private lower Vietoris example with the binary prefix tree
---
## Definition

Take the [product](../../operators/product.md) of the
[private extension of the lower Vietoris hyperspace](../lower-mad-private/index.md)
and the [binary prefix tree](../binary-prefix/index.md).
