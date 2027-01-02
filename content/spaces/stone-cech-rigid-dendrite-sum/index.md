---
name: Stone–Čech compactification of a sum of rigid dendrites
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RigidSumStoneCech.not_preconnected, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.RigidSumStoneCech.not_preconnected inferInstance"}
lean:
  type: TopologyByExample.RigidSumStoneCech
  module: TopologyByExample.Spaces.RigidSumStoneCech
forms:
  subject: the Stone–Čech compactification of a sum of rigid dendrites
---
## Definition

Let $(D_n)_{n\in\mathbb N}$ be the pairwise nonhomeomorphic [subtrees of the rigid dendrite](../../families/rigid-slot-sums/index.md) used for the rigid slot sums. Let $Y$ be their disjoint sum. The space is the
[Stone–Čech compactification](../../glossary/stone-cech-compactification.md) $K=\beta Y$.

## Description

Each $D_n$ is open and closed in $K$, and their union $Y$ is dense. The space is [compact](compact.md), [Hausdorff](t2.md), [separable](separable.md), [not metrizable](metrizable.md) and [not connected](connected.md). The identity is its [only homeomorphism](rigid.md).
