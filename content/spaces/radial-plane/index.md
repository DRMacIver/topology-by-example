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
$t \mapsto p + tv$ from $\mathbb{R}$, with $p, v \in \mathbb{R}^2$, is continuous: in that finest
topology a set is open exactly when its preimage under each of these maps is open, and the preimage
of $U$ is $U \cap L$ carried to $\mathbb{R}$ when $v \ne 0$ and $L$ is the line through $p$ in
direction $v$, and is $\emptyset$ or $\mathbb{R}$ when $v = 0$. This topology is also called the *core
topology*.

## Description

Every line $t \mapsto p + tv$ [is continuous](results/lines-continuous.md), and the topology
[is finer than the Euclidean one](results/finer-than-euclidean.md), so the space is
[submetrizable](submetrizable.md). Segments make it [injectively path connected](injectively-path-connected.md) and
[locally injectively path connected](locally-injectively-path-connected.md). The points with rational coordinates are
dense, so it is [separable](separable.md), and it is a [Baire space](baire.md).

A set meeting every line in finitely many points
[is closed and discrete](results/finite-on-lines-closed-discrete.md); so the unit circle
[is a closed discrete set of cardinality at least $\mathfrak{c}$](results/circle-closed-discrete.md), and the
space, being separable, is [not normal](../../theorems/jones-lemma-implies-not-normal.md) and
[not countably paracompact](../../theorems/jones-lemma-implies-not-countably-paracompact.md). The space is
[not Fréchet–Urysohn](frechet-urysohn.md), hence
[not first countable](../../theorems/first-countable-implies-frechet-urysohn.md). It is
[not semiregular](semiregular.md), and the first-coordinate projection shows that it is
[not pseudocompact](pseudocompact.md).
