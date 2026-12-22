---
name: Colimit power of the gated slalom continuum
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedSlalom.ColimitSpace
  module: TopologyByExample.Spaces.GatedSlalom
forms:
  subject: the colimit power of the gated slalom continuum
---
## Definition

Let $K$ be the [gated slalom continuum](../gated-slalom-continuum/index.md) with a chosen basepoint $x_0 \in K$. The space is the direct limit $\varinjlim_{n \in \mathbb{N}} K^n$ of the finite powers of $K$ under the padding inclusions $(x_0, \dots, x_{n-1}) \mapsto (x_0, \dots, x_{n-1}, x_0)$, equipped with the final topology.

## Description

Because $K$ is compact, Hausdorff, connected, locally connected, sequentially discrete, $\sigma$-linked in all finite powers, non-separable, and of cardinality $2^{\mathfrak{c}}$, its colimit power is [normal](../../properties/normal.md), [Hausdorff](../../properties/t2.md), [$\sigma$-compact](../../properties/sigma-compact.md), [non-compact](../../properties/compact.md), [meagre](../../properties/second-category.md), [connected](../../properties/connected.md), [locally connected](../../properties/locally-connected.md), [sequentially discrete](../../properties/sequentially-discrete.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), is [non-separable](../../properties/separable.md), contains a copy of $\beta\mathbb{N}$, and has [cardinality $2^{\mathfrak{c}}$](../../properties/cardinality-2-to-c.md).
