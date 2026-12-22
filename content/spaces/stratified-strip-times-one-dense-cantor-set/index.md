---
name: "Product of the stratified product of the Cantor set and an interval and the Cantor set with one dense set declared open"
aliases: []
construction:
  operator: product
  args: [stratified-strip, one-dense-cantor-set]
lean:
  type: "TopologyByExample.StratifiedStrip.Space × TopologyByExample.OneDenseCantor.Space"
  module: TopologyByExample.Spaces.StrataProducts
forms:
  subject: "the product of the stratified product of the Cantor set and an interval and the Cantor set with one dense set declared open"
---
## Definition

The space is the [product](../../operators/product.md) of the [stratified product of the Cantor set and an interval](../stratified-strip/index.md) and the [Cantor set with one dense set declared open](../one-dense-cantor-set/index.md).

## Description

The space is [second countable](../../theorems/product-second-countable.md), [metacompact](metacompact.md) and [pseudocompact](pseudocompact.md), but
[not semiregular](../../theorems/product-semiregular.md). It is [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md).
