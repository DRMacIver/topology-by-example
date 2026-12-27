---
name: Square of the sum of two Moore spaces with shifted oscillations
construction:
  operator: product
  args: [paired-moore, paired-moore]
lean:
  type: TopologyByExample.PairedMoore.Space × TopologyByExample.PairedMoore.Space
  module: TopologyByExample.Theorems.PairedMooreSquare
forms:
  subject: the square of the sum of two Moore spaces with shifted oscillations
---
## Definition

Let $X$ be the [sum of the two Moore spaces with shifted oscillations](../paired-moore/index.md).
Take $X\times X$ with the product topology.

## Description

Each factor is [Rothberger](../paired-moore/rothberger.md) and
[Hurewicz](../paired-moore/hurewicz.md). The square is
[not Lindelöf](lindelof.md). The obstruction comes from pairs of points
in different summands with the same ordinal index.
