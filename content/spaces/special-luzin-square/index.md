---
name: Square of the special Luzin set
construction:
  operator: product
  args: [special-luzin-set, special-luzin-set]
requires: [ch]
lean:
  type: TopologyByExample.SpecialLuzinSpace × TopologyByExample.SpecialLuzinSpace
  module: TopologyByExample.Spaces.SpecialLuzinMenger
forms:
  subject: the square of the special Luzin set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Take two copies of the
[special Luzin set](../special-luzin-set/index.md) $L\subseteq\mathbb Z^{\mathbb N}$
and give $L\times L$ the product topology.

## Description

Each factor is [Rothberger](../special-luzin-set/rothberger.md).
Nevertheless the square is [not Menger](menger.md). The key is that
addition maps the square [onto the whole space of integer sequences](../special-luzin-set/results/full-sumset.md).
