---
name: Square of Novak's space
construction:
  operator: product
  args: [novak-space, novak-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.NovakSpace.Carrier × TopologyByExample.NovakSpace.Carrier"
  module: TopologyByExample.Spaces.SetTheoretic.Bundle04
forms:
  subject: the square of Novak's space
---
## Definition

The [product](../../operators/product.md) of [Novak's space](../novak-space/index.md) with itself.

## Description

Although [Novak's space](../novak-space/index.md) is Hausdorff, countably compact, limit point compact, and pseudocompact, its square is [not countably compact](countably-compact.md) and [not pseudocompact](pseudocompact.md). Since the square is $T_1$, it is also not limit point compact.
