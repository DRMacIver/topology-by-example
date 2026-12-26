---
name: Closed extension of a Menger set of reals times the circle
construction:
  operator: product
  args: [closed-extension-menger-set, circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ClosedExtension TopologyByExample.SatSEMengerSet.MengerSetSpace × Circle
  module: TopologyByExample.Theorems.MengerHomotopy
forms:
  subject: the closed extension of a Menger set of reals times the circle
---
## Definition

Take the [product](../../operators/product.md) of the
[closed extension of a Menger set of reals](../closed-extension-menger-set/index.md)
with the [circle](../circle/index.md).

## Description

The product has the homotopy type of the circle, so its
[Euler characteristic vanishes](../../theorems/product-euler-characteristic-zero-contractible-factor.md).
It is [Menger but not strategically Menger](../../theorems/menger-prescribed-homotopy-type.md),
since those properties are determined by the original set of reals.
