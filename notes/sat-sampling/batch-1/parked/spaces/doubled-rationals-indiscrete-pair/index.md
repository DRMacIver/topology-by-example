---
name: Line with doubled rationals times the indiscrete pair
aliases: []
construction:
  operator: product
  args: [line-with-doubled-rationals, indiscrete-pair]
lean: null
forms:
  subject: the product of the line with doubled rationals and the indiscrete pair
---
## Definition

Give the Cartesian product of the [line with doubled rationals](../line-with-doubled-rationals/index.md)
and the [two-point indiscrete space](../indiscrete-pair/index.md) the product topology. Its open sets are
the sets $U \times \{0, 1\}$ with $U$ open in the line with doubled rationals.

## Description

A point $(x, 0)$ and the point $(x, 1)$ have exactly the same neighbourhoods, so the space is not
$T_0$ and in particular [not locally metrizable](../../theorems/product-locally-metrizable.md), but
it is [locally pseudometrizable](../../theorems/product-locally-pseudometrizable.md). Because
the line with doubled rationals is [not countably metacompact](../line-with-doubled-rationals/countably-metacompact.md),
neither is the product. Every nonempty closed subset contains a pair $(x, 0)$, $(x, 1)$ of points that
cannot be separated, so there is no nonempty closed discrete set, and the space is
[collectionwise Hausdorff](../../theorems/product-indiscrete-collectionwise-hausdorff.md).
