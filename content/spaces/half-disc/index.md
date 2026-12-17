---
name: "Half-disc topology"
aliases: []
cross_ids:
  steen-seebach: [78]
  pi-base: S000070
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.HalfDisc"
  module: TopologyByExample.Spaces.SparseTwin028
---
## Definition

Let $H = \{(x, y) \in \mathbb{R}^2 : y > 0\}$ be the open upper half-plane and
$L = \{(x, 0) : x \in \mathbb{R}\}$ the $x$-axis. For $x \in \mathbb{R}$ and $r > 0$ let
$$H_r(x) = \{(a, b) : (a - x)^2 + b^2 < r^2,\ b > 0\},$$
the open half-disc of radius $r$ over $(x, 0)$. The **half-disc topology** is the topology on
$H \cup L$ in which a set $U$ is open if each point of $U \cap H$ is the centre of a Euclidean open
disc contained in $U$, and for each $(x, 0) \in U$ there is an $r > 0$ with $H_r(x) \subseteq U$.

A point of $H$ thus has its Euclidean neighbourhoods, and the sets $\{(x, 0)\} \cup H_r(x)$,
$r > 0$, form a neighbourhood base at $(x, 0)$.

## Description

The topology is [finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). The open half-plane
[is an open subspace carrying its Euclidean topology](results/open-half-plane-euclidean.md), and it
is dense, which makes the space [separable](separable.md) and a [Baire space](baire.md). It is
[first countable](first-countable.md). Each point $(x, 0)$ of the axis is joined to a point above it
by a vertical segment, which is a path, and the half-discs $H_r(x)$ are convex, so the space is
[path connected](path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md).

The $x$-axis [is a closed discrete set of cardinality $\mathfrak{c}$](results/axis-closed-discrete.md),
so the space [has such a set](closed-discrete-continuum.md), and, being separable, is [not normal](../../theorems/jones-lemma-implies-not-normal.md)
and [not countably paracompact](../../theorems/jones-lemma-implies-not-countably-paracompact.md),
though it is [countably metacompact](countably-metacompact.md). The closure of a basic neighbourhood of a point of the axis contains
other points of the axis, so the space is [not semiregular](semiregular.md); the first
coordinate shows that it is [not pseudocompact](pseudocompact.md).
