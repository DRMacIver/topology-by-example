---
name: "Infinite broom"
aliases: []
cross_ids:
  steen-seebach: [119]
  pi-base: S000116
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.InfiniteBroom"
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle01
forms:
  subject: the infinite broom
---
## Definition

For $n \in \mathbb{N}$ let
$$L_n = \bigl\{\bigl(t, \tfrac{t}{n + 1}\bigr) : 0 \le t \le 1\bigr\}$$
be the segment in the plane from the origin $o = (0, 0)$ to the point $(1, 1/(n + 1))$; the
segments $L_n$ are the *bristles*. The **infinite broom** is the subset
$$B = \bigcup_{n \in \mathbb{N}} L_n \cup \bigl((1/2, 1] \times \{0\}\bigr)$$
of the plane, with the subspace topology. The bristles all meet at $o$, and as $n$ grows they
flatten towards the segment $[0, 1] \times \{0\}$, of which only the half $(1/2, 1] \times \{0\}$
belongs to $B$. In particular $B$ contains no point $(x, 0)$ with $0 < x \le 1/2$.

## Description

The infinite broom is [connected](connected.md), since it lies between the union of the
bristles, which is path connected, and its closure, but it is
[not path connected](path-connected.md): no path joins $(1, 0)$ to the vertex $o$. It is
[not locally connected](locally-connected.md) at $(1, 0)$, where the ends $(1, 1/(n + 1))$ of the
bristles accumulate, and it is [not weakly locally compact](weakly-locally-compact.md): every
neighbourhood of $o$ contains points of the bristles converging to points $(x, 0)$ with
$0 < x < 1/2$, which are missing. Since
[compact spaces are weakly locally compact](../../theorems/compact-implies-weakly-locally-compact.md),
it is not compact. Yet it is [σ-compact](sigma-compact.md) and
[completely metrizable](completely-metrizable.md), and it is
[not totally path disconnected](totally-path-disconnected.md), since each bristle is a path.

Its [closure in the plane](results/closure.md) is the
[closed infinite broom](../closed-infinite-broom/index.md), which is compact and path connected.
