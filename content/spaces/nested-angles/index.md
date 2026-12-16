---
name: "Nested angles"
aliases: []
cross_ids:
  steen-seebach: [122]
  pi-base: S000119
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.NestedAngles"
  module: TopologyByExample.Spaces.General.Bundle02
---
## Definition

Let $a = (0, 1)$. For each integer $n \ge 1$ let
$$S_n = \Bigl\{\bigl(x, 1 - \tfrac{x}{n + 1}\bigr) : 0 \le x \le n\Bigr\}$$
be the segment in the plane from $a$ to the point $(n, 1/(n + 1))$, and let
$$H_n = \Bigl\{\bigl(x, \tfrac{1}{n + 1}\bigr) : x \le n\Bigr\}$$
be the horizontal half-line ending at that point. The union $S_n \cup H_n$ is the $n$-th *angle*.
The **nested angles** space is
$$X = \bigcup_{n \ge 1} (S_n \cup H_n) \cup \bigl(\mathbb{R} \times \{0\}\bigr),$$
the angles together with the horizontal axis, with the subspace topology of the plane.

## Description

All the angles share the vertex $a$, so their union is connected, and the horizontal axis lies in
its closure; so $X$ is [connected](connected.md). It is
[not path connected](path-connected.md): no path joins the origin to $a$. It is
[not locally connected](locally-connected.md) at the origin, where the half-lines accumulate on the
axis. For each $x > 0$ the points $(x, 1 - x/(n + 1))$ of the segments $S_n$, $n \ge x$, converge to $(x, 1)$,
which is not in $X$, and so
[no compact set is a neighbourhood of $a$](results/apex-no-compact-neighbourhood.md); so $X$
is [not weakly locally compact](weakly-locally-compact.md). Nevertheless $X$ is
[σ-compact](sigma-compact.md), and it is [completely metrizable](completely-metrizable.md), being a
[$G_\delta$ subset of the plane](results/g-delta.md). It is
[not totally path disconnected](totally-path-disconnected.md).
