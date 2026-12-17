---
name: "Closed infinite broom"
aliases: []
cross_ids:
  steen-seebach: [120]
  pi-base: S000117
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedInfiniteBroom"
  module: TopologyByExample.Spaces.SparseTwin018
forms:
  subject: the closed infinite broom
---
## Definition

For $n \in \mathbb{N}$ let
$$L_n = \bigl\{\bigl(t, \tfrac{t}{n + 1}\bigr) : 0 \le t \le 1\bigr\}$$
be the segment in the plane from the origin $o = (0, 0)$ to the point $(1, 1/(n + 1))$; the
segments $L_n$ are the *bristles*, and $L_\infty = [0, 1] \times \{0\}$ is the *handle*. The
**closed infinite broom** is the subset
$$C = \bigcup_{n \in \mathbb{N}} L_n \cup L_\infty$$
of the plane, with the subspace topology. Writing $T = \{0\} \cup \{1/(n + 1) : n \in \mathbb{N}\}$
for the set of slopes, $C$ is the set of points $(t, ts)$ with $t \in [0, 1]$ and $s \in T$.

## Description

The closed infinite broom is [compact](compact.md) and [metrizable](metrizable.md), and it is
[injectively path connected](injectively-path-connected.md) (hence path connected, since
[injectively path connected spaces are path connected](../../theorems/injectively-path-connected-implies-path-connected.md)),
because every bristle and the handle pass through $o$. But it is
[not locally connected](locally-connected.md): near the point $(1, 0)$ it consists of pieces of
infinitely many bristles, and
[a connected set off the vertical axis lies on a single segment through the origin](results/one-segment.md).
So path connectedness does not imply local connectedness, even for compact metrizable spaces. Since
[locally path connected spaces are locally connected](../../theorems/locally-path-connected-implies-locally-connected.md),
it is not locally path connected either.

The closed infinite broom is the [closure](../infinite-broom/results/closure.md) of the
[infinite broom](../infinite-broom/index.md), which lacks the points $(x, 0)$ with $0 < x \le 1/2$ of the handle; the infinite broom is
[not path connected](../infinite-broom/path-connected.md) and
[not weakly locally compact](../infinite-broom/weakly-locally-compact.md).
