---
name: Countable grid with cofinite traces on every row
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RowwiseCofinite.Grid
  module: TopologyByExample.Spaces.RowwiseCofinite
forms:
  subject: the grid with cofinite traces on every row
---
## Definition

Let $X=\mathbb N\times\mathbb N$, with rows $R_i=\{i\}\times\mathbb N$.
Declare the empty set open. A nonempty set $U$ is open exactly when
$R_i\setminus U$ is finite for every $i$. This condition is preserved
by finite intersections and by any union containing a nonempty open set.

Equivalently, remove the generic point $p$ from the
[cofinite rows with a generic point](../generic-rows/index.md).
The nonempty opens in the grid are precisely the traces of the
ambient nonempty opens, since adjoining $p$ to any such $U$ gives
an open set there.

## Description

This [countable](countable.md) [$T_1$](t1.md) space is
[Fréchet–Urysohn](frechet-urysohn.md) and has a
[countable $k$-network](countable-k-network.md), yet it lacks
[countable $\pi$-character](countable-pi-character.md).
Its [compact subsets](results/compact-sets.md) meet only finitely
many rows, while every nonempty open set meets every row. Thus the space is [hemicompact](hemicompact.md),
[hyperconnected](hyperconnected.md) and
[nowhere locally compact](nowhere-locally-compact.md).
It is also [nodec](nodec.md).
