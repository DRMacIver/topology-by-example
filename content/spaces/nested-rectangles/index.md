---
name: "Nested rectangles"
aliases: []
cross_ids:
  steen-seebach: [115]
  pi-base: S000112
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.NestedRectangles"
  module: TopologyByExample.Spaces.NestedRectangles
---
## Definition

For each integer $k \ge 1$ let $R_k$ be the boundary of the rectangle in the plane centred at the
origin, of width $2k/(k + 1)$ and height $2k$:
$$R_k = \Bigl\{(x, y) : |x| = \tfrac{k}{k + 1},\ |y| \le k\Bigr\} \cup
\Bigl\{(x, y) : |y| = k,\ |x| \le \tfrac{k}{k + 1}\Bigr\}.$$
Let $L_1$ and $L_2$ be the vertical lines $x = 1$ and $x = -1$. The **nested rectangles** space is
$$N = L_1 \cup L_2 \cup \bigcup_{k \ge 1} R_k,$$
with the subspace topology of the plane.

## Description

The rectangles are nested: each lies inside the next, and their vertical sides approach the two
lines $L_1$ and $L_2$ while their horizontal sides move off to infinity. So $N$ is
[closed in the plane](results/closed.md), and it is [completely metrizable](completely-metrizable.md),
[σ-compact](sigma-compact.md) and [weakly locally compact](weakly-locally-compact.md). It is
[not compact](compact.md), being unbounded, and [not connected](connected.md): the rectangle $R_1$ is
open and closed in $N$. It is [not locally connected](locally-connected.md) at $(1, 0)$, where the
vertical sides of the rectangles accumulate on the line $L_1$, and it is
[not totally path disconnected](totally-path-disconnected.md).
