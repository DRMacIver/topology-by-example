---
name: Rational grid
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalGrid.Space false
  module: TopologyByExample.Spaces.RationalGrid
forms:
  subject: the rational grid
---
## Definition

The **rational grid** is the subspace
$$
G=(\mathbb Q\times\mathbb R)\cup(\mathbb R\times\mathbb Q)
$$
of the Euclidean plane. It consists of all the horizontal and vertical lines
through points with both coordinates rational.

## Description

The grid is [path connected](path-connected.md) and
[locally path connected](locally-path-connected.md), yet deleting
[the countable set of rational pairs](has-countable-dispersion-set.md)
leaves a totally disconnected space. It is
[$\sigma$-compact](sigma-compact.md) and [meagre in itself](second-category.md).
[Adding part of a diagonal](../rational-grid-with-diagonal/index.md) preserves
[local path connectedness](../rational-grid-with-diagonal/locally-path-connected.md)
and destroys [$\sigma$-compactness](../rational-grid-with-diagonal/sigma-compact.md).
