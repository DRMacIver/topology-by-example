---
name: Double arrow cylinder
construction:
  operator: product
  args: [double-arrow, unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleArrow × unitInterval
  module: TopologyByExample.Spaces.DoubleArrow
forms:
  subject: the double arrow cylinder
---
## Definition

The [product](../../operators/product.md) of the
[double arrow space](../double-arrow/index.md)
and the [unit interval](../unit-interval/index.md).

## Description

This compact Hausdorff space is
[hereditarily Lindelöf](../../theorems/product-hereditarily-lindelof-second-countable.md)
since the [first factor is hereditarily Lindelöf](../double-arrow/hereditarily-lindelof.md)
and the second is second countable. In particular it is
[hereditarily paracompact](../../theorems/hereditarily-lindelof-regular-implies-hereditarily-paracompact.md).

It is not monotonically normal. Otherwise, since a countable
subset of the interval need not be closed, the first factor would
have a [regular $G_\delta$ diagonal](../../theorems/product-monotonically-normal-diagonal.md).
This would [make it metrizable](../../theorems/linearly-orderable-gdelta-diagonal-implies-metrizable.md).
But it is [separable](../double-arrow/separable.md) and
[not second countable](../double-arrow/second-countable.md).
