---
name: 'Cantor set with cofinite arcs across dyadic gaps'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CantorCofiniteArcs
  module: TopologyByExample.Spaces.CantorSetCofiniteArcs
forms:
  subject: 'the Cantor set with cofinite arcs across dyadic gaps'
---
## Definition

Let $f : \mathbb{R} \to \mathbb{R}$ be the Cantor function, the continuous monotone function equal to $0$ on $(-\infty, 0]$, equal to $1$ on $[1, \infty)$, and satisfying $f(t) = f(3t)/2$ for $t \le 1/3$, $f(t) = 1/2$ for $t \in [1/3, 2/3]$, and $f(t) = (1 + f(3t - 2))/2$ for $t \ge 2/3$. Let $L \subseteq \mathbb{R}$ be the open set of points on some open neighbourhood of which $f$ is constant, and let $K = I \setminus L$ be the middle-thirds Cantor set inside the unit interval $I = [0, 1]$. For each $x \in I$, let $G(x)$ denote the order-connected component of $x$ in $I \setminus K$ (a *gap* of $K$, empty when $x \in K$).

Let $X$ be the unit interval $I$ with the topology in which a subset $U \subseteq I$ is open if and only if:

1. $U$ is open in the usual Euclidean topology on $I$;
2. for every $y \in U$, the set $G(y) \setminus U$ is finite;
3. whenever $x \in U$ lies in the Euclidean closure of a gap $G(y)$ with $x \notin G(y)$, the entire gap $G(y)$ is contained in $U$.

These conditions are preserved by arbitrary unions and finite intersections and hold for $\emptyset$ and $I$, so they define a topology on $X$. On each gap $G(y)$, the subspace topology is the cofinite topology, while every neighbourhood of an endpoint of $G(y)$ contains the whole gap.

## Description

The identity map $I \to X$ is a continuous bijection, so $X$ is [compact](compact.md) and [injectively path connected](injectively-path-connected.md), hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md) and [connected](../../theorems/path-connected-implies-connected.md). It has a [compact open basis](compact-open-basis.md), is [locally injectively path connected](locally-injectively-path-connected.md) (hence [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md)), is [T₀](t0.md) and [not T₁](t1.md), and is of [second category](second-category.md). The Cantor function $f$ remains continuous on $X$ because it is constant on each gap, and pulling back oscillating functions along $f$ shows that $X$ is [not an F-space](f-space.md), hence [not an F-space in the zero-set sense](../../theorems/zero-set-f-space-implies-f-space.md) and [not basically disconnected](../../theorems/basically-disconnected-implies-zero-set-f-space.md).
