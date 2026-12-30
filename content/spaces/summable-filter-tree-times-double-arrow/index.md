---
name: Product of the summable tree and the double arrow space
construction:
  operator: product
  args: [summable-filter-tree, double-arrow]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FilterTree.SummableTree × TopologyByExample.DoubleArrow"
  module: TopologyByExample.Spaces.SummableArrow
forms:
  subject: the product of the summable tree and the double arrow space
---
## Definition

Take the [product](../../operators/product.md) $T\times D$ of the
[tree of the summable ideal](../summable-filter-tree/index.md) with
the [double arrow space](../double-arrow/index.md).

## Description

The tree has [countable fan tightness](../summable-filter-tree/countable-fan-tightness.md)
and the double arrow is [first countable](../double-arrow/first-countable.md).
Thus the product has
[countable fan tightness](../../theorems/product-countable-fan-tightness-first-countable.md).
It [cannot have countable strong fan tightness](../../theorems/product-countable-strong-fan-tightness-reflection.md)
because [the tree fails it](../summable-filter-tree/countable-strong-fan-tightness.md).

Each compact subset lies over [finitely many words](results/compact-sets.md).
There are only countably many finite sets of words, so the product is
[hemicompact](../../properties/hemicompact.md) and hence [Markov $k$-Rothberger](../../theorems/hemicompact-implies-markov-k-rothberger.md).
The tree is countable and has [no isolated points](../summable-filter-tree/baire.md),
so the vertical copies of the double arrow are countably many closed nowhere
dense sets covering the product. In particular the product is
[not a Baire space](../../theorems/product-baire-transfers.md).

A [countable network on the product](../../theorems/product-countable-network.md)
would yield one on the compact Hausdorff double arrow, forcing
[second countability](../../theorems/compact-hausdorff-countable-network-second-countable.md).
This [fails for the double arrow](../double-arrow/second-countable.md),
so the product has no countable network.
