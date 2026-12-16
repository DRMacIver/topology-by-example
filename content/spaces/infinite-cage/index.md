---
name: "Infinite cage"
aliases: []
cross_ids:
  steen-seebach: [123]
  pi-base: S000120
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.InfiniteCage"
  module: TopologyByExample.Spaces.General.Bundle07
---
## Definition

For each integer $n \ge 1$ let
$$A_n = \{(1/n, y, 0) : 0 \le y \le 3n\}, \qquad
B_n = \{(0, y, 0) : 2n - \tfrac12 \le y \le 2n + \tfrac12\},$$
two segments in $\mathbb{R}^3$, and let
$$C_n = \bigl\{\bigl(x, 2n, x(\tfrac1n - x)\bigr) : 0 \le x \le \tfrac1n\bigr\},$$
an arc in the plane $y = 2n$ joining the point $(0, 2n, 0)$ of $B_n$ to the point
$(1/n, 2n, 0)$ of $A_n$. Let $D_n = A_n \cup B_n \cup C_n$. The **infinite cage** is
$$X = \bigcup_{n \ge 1} D_n,$$
with the subspace topology of $\mathbb{R}^3$.

## Description

The sets $D_n$ are [pairwise disjoint, compact and path connected](results/pieces.md), so $X$ is
[σ-compact](sigma-compact.md). Every point of a segment $B_n$ is a limit of points of the segments
$A_k$, and this makes $X$ [connected](connected.md); but a path in $X$ stays in one of the sets
$D_n$, so $X$ is [not path connected](path-connected.md). It is
[not locally connected](locally-connected.md), and
[the end $(0, 5/2, 0)$ of $B_1$ has no compact neighbourhood](results/no-compact-neighbourhood.md),
so $X$ is [not weakly locally compact](weakly-locally-compact.md). It is a
[$G_\delta$ subset of $\mathbb{R}^3$](results/g-delta.md), hence
[completely metrizable](completely-metrizable.md), and it is
[not totally path disconnected](totally-path-disconnected.md).
