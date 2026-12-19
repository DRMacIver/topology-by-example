---
name: Dense-point extension of the rigid cardinal-labelled tree
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
  - {condition: inseparable-point, status: lean, lean: TopologyByExample.densePoint_inseparable}
lean:
  type: TopologyByExample.Spaces.RigidTree.DenseExtension
  module: TopologyByExample.Spaces.RigidTreeProperties
forms:
  subject: the dense-point extension of the rigid cardinal-labelled tree
---
## Definition

Let $T$ be the [rigid cardinal-labelled tree](../rigid-cardinal-tree/index.md). The space is
$T \cup \{p\}$ for a new point $p$, where a set $U$ is open if $U \cap T$ is open in $T$ and,
when $p \in U$, the complement $T \setminus U$ is nowhere dense in $T$.

## Description

$T$ is an open subspace. Every nonempty open set of $T$ is uncountable, so every countable set
of $T$ is nowhere dense and closed, and the point $p$ cannot be separated from any point of $T$:
the space is [connected](connected.md) but not [Hausdorff](t2.md). Removing $p$ leaves the
totally disconnected space $T$, so $p$ is a [dispersion point](has-dispersion-point.md). Every
homeomorphism fixes $p$ and so restricts to a homeomorphism of $T$; the space is
[rigid](rigid.md).
