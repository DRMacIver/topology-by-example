---
name: Arcless frame
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SineFrame.Frame
  module: TopologyByExample.Spaces.SineFrame
forms:
  subject: the arcless frame
---
## Definition

Choose distinct points $p,q$ of the
[iterated radial sine continuum](../arcless-hereditarily-decomposable-continuum/index.md)
$K$. The **arcless frame** is the subspace of $K^4$ consisting of
tuples with at least two coordinates equal to $p$ and at least one
equal to $q$.

For distinct indices $i,j$ an edge is the copy of $K$ obtained by
fixing coordinate $i$ at $q$, letting coordinate $j$ vary and fixing
the remaining two coordinates at $p$. The frame is the union of
these twelve edges.

## Description

The frame is [compact](compact.md), [connected](connected.md) and
[metrizable](metrizable.md). Every [path is constant](totally-path-disconnected.md),
yet cyclic rotation of the coordinates is a
[fixed-point-free homeomorphism](fixed-point-property.md).
Each point is [fixed by some nonidentity transposition](nontrivial-point-stabilizers.md).
The frame has a [countable dispersion set](has-countable-dispersion-set.md).
