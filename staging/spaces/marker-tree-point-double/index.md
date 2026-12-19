---
name: "Doubled marked dispersion tree over the natural numbers"
aliases: []
construction: base
lean:
  type: "TopologyByExample.MarkerPoint.MarkerDoublePoint"
  module: TopologyByExample.Wip.MarkerPoint
---
## Definition

Let $W$ be the railway tree of the [rigid marked dispersion tree](../marker-tree-point-rigid/index.md) over the natural numbers. The space is $W \times \{0, 1\}$, placed in $\ell^1 \times \mathbb{R}$, together with a common point at infinity $p$, obtained by mapping $y$ to $\bigl(h(y)^2 y, h(y)\bigr)$ with $h(y) = (1 + \lVert y\rVert)^{-1}$ and adjoining the origin.
