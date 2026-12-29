---
name: Arens space with bridges
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ArensWithBridges.Space
  module: TopologyByExample.Spaces.ArensWithBridges
forms:
  subject: Arens space with bridges
---
## Definition

Let $A$ be [Arens space](../arens-space/index.md), with grid points
$x_{m,n}$, column limits $y_m$ and top point $z$. Adjoin two points
$p$ and $\infty$ and a point $c_{m,n}$ for each $(m,n)\in\mathbb N^2$,
all distinct. Call $p$ the *hub* and the points $c_{m,n}$ the *bridges*.
A subset $U$ of the resulting set $X$ is open if and only if it satisfies
all four conditions below.

- $U\cap A$ is open in $A$.
- If $U$ contains a point other than the hub or a grid point, then $p\in U$.
- If $c_{m,n}\in U$, then $x_{m,n}\in U$.
- If $\infty\in U$, then $X\setminus U$ is finite.

These conditions hold for the empty set and for $X$. They pass to
arbitrary unions and finite intersections, since the same is true of
openness in $A$ and a finite intersection of cofinite sets is cofinite.

## Description

The point $\infty$ gives [compactness](compact.md). The bridges force
each continuous real-valued function to take the same value on the
grid as at the hub. In fact the space is [strongly connected](strongly-connected.md)
and hence [basically disconnected](../../theorems/strongly-connected-implies-basically-disconnected.md).

The space is [countable](countable.md) and [$T_{1/2}$](t-half.md),
with [dense isolated points](dense-isolated-points.md).
It is [weakly first countable](weakly-first-countable.md), yet the
[copy of Arens space](results/embedding.md) prevents it from being
[Fréchet–Urysohn](frechet-urysohn.md).
