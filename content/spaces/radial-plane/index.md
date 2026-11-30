---
name: "Radial plane"
aliases: []
cross_ids:
  pi-base: S000175
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.RadialPlane"
  module: TopologyByExample.Spaces.RadialPlane
---
## Definition

The **radial plane** is $\mathbb{R}^2$ with the topology in which a set $U$ is open if it meets every
line $L$ in a set open in $L$ (for the Euclidean topology of the line). Equivalently, every point
$p$ of $U$ lies, on each line through $p$, in an open segment contained in $U$; the segment may get
shorter as the direction changes. It is the finest topology for which every map
$t \mapsto p + tv$ from $\mathbb{R}$ is continuous. This topology is also called the *core
topology*.

## Description

Every line [carries a continuous parametrisation](results/lines-continuous.md), and the topology
[is finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). Segments make it [path connected](path-connected.md) and
[locally path connected](locally-path-connected.md). The points with rational coordinates are
dense, so it is [separable](separable.md), and it is a [Baire space](baire.md).

Open sets need contain no Euclidean disc. A set meeting every line in finitely many points
[is closed and discrete](results/finite-on-lines-closed-discrete.md); so the unit circle
[is a closed discrete set of cardinality $\mathfrak{c}$](results/circle-closed-discrete.md), and the
space, being separable, is neither normal nor countably paracompact. Convergent sequences are rare:
the space is [not Fréchet–Urysohn](frechet-urysohn.md), hence not first countable. It is
[not semiregular](semiregular.md), and the first coordinate shows that it is
[not pseudocompact](pseudocompact.md).
