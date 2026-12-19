---
name: Metric bouquet of rigid squares
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidSquareBouquet.Space
  module: TopologyByExample.Spaces.RigidSquareBouquet
forms:
  subject: the metric bouquet of rigid squares
---
## Definition

Let $K$ be the [rigid square](../rigid-square/index.md) with a compatible metric $d$.
For $t \in [0,1]$, let $p(t)$ be the point $(0,t)$ on the left edge of its base square.
Take all functions $f \colon [0,1] \to K$ whose values differ from
those of $p$ in at most one coordinate. Equip this set with the metric
$$
D(f,g) = \sup_{t \in [0,1]} d(f(t),g(t)).
$$
Varying the value at $t$ gives a copy $K_t$ of $K$. All copies meet at $p$.

## Description

This space is [connected](connected.md), [nonseparable](separable.md) and
[rigid](rigid.md). Removing $p$ leaves the
[sum of punctured rigid squares](../punctured-rigid-square-sum/index.md).
