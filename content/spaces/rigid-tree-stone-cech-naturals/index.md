---
name: "Rigid tree attached to the Stone–Čech compactification of the naturals"
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.RigidTreeAttachment.Space.tree []⟩"}
lean:
  type: "TopologyByExample.RigidTreeAttachment.Stone"
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle07
forms:
  subject: "the rigid tree attached to the Stone–Čech compactification of the naturals"
---
## Definition

Let $Z$ be a separable space with a dense sequence $(z_n)$, and let $T$ be the
[rigid tree layer](../rigid-tree-layer/index.md). Partition $T$ into clopen sets $T_{n,k}$, one for
each pair of natural numbers. The underlying set is the disjoint union $Z \sqcup T$, and
$\pi \colon Z \sqcup T \to Z$ is the identity on $Z$ and sends $T_{n,k}$ to $z_n$. A set $U$ is open
when $U \cap T$ is open in $T$ and for every $z \in U \cap Z$ there are an open neighbourhood $W$ of
$z$ in $Z$ and a number $m$ such that $U$ contains every point of $W$ and every point of $T_{n,k}$
with $z_n \in W$ and $k \ge m$.

Here $Z$ is the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md),
$\beta\mathbb{N}$.

## Description

The tree is a dense open subspace and $\beta\mathbb{N}$ embeds as a closed retract. The space is
[rigid](rigid.md), [zero-dimensional](zero-dimensional.md),
[separable](separable.md) and [σ-compact](sigma-compact.md), and it
[contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md).
