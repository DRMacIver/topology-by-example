---
name: Rational grid with an irrational part of a diagonal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalGrid.Space true
  module: TopologyByExample.Spaces.RationalGrid
forms:
  subject: the rational grid with an irrational part of a diagonal
---
## Definition

Let $G=(\mathbb Q\times\mathbb R)\cup(\mathbb R\times\mathbb Q)$ be the
[rational grid](../rational-grid/index.md) in the Euclidean plane.
On the line $x+y=\sqrt 2$ include every point at which $x-y$ is irrational.
The resulting space is
$$
X=G\cup\{(x,y)\in\mathbb R^2:x+y=\sqrt 2,\ x-y\notin\mathbb Q\}
$$
with the subspace topology.

## Description

The enlarged grid is [path connected](path-connected.md) and
[locally path connected](locally-path-connected.md). An infinite staircase
of shrinking steps gives a path from the grid to each added point.
The rational pairs still form a
[countable dispersion set](has-countable-dispersion-set.md).
The space is [meagre in itself](second-category.md), and the trace of the
diagonal prevents [$\sigma$-compactness](sigma-compact.md).
