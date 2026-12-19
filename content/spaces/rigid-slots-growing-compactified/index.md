---
name: 'One-point compactification of a rigid dendrite sum with positive unbounded multiplicities'
aliases: []
family: rigid-slot-compactifications
hypothesis: [inf-moving, moving, three, unbounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.growing'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.growing], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  three: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  unbounded: 'by intro m K; refine ⟨K, ?_⟩; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
example: '$n+2$ slots of the $n$-th type'
example_name: 'the compactified sum with $n+2$ slots of the $n$-th type'
order: 6
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with $n+2$ slots of the $n$-th type'
---
## Definition

For each $n\in\mathbb{N}$ take the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) with multiplicity $m(n)$.
Let the multiplicities be positive and unbounded. For example, take $m(n)=n+2$.
Form the disjoint sum of all these copies, each open with its original topology.
Take its [one-point compactification](../../families/rigid-slot-compactifications/index.md).
A neighbourhood base at the added point $\infty$ consists of the complements of finite unions of whole copies.
Indeed, each such union is compact, and any compact subset of the sum meets only finitely
many copies since the copies form an open cover.

## Description

Cycling the copies of each type simultaneously, fixing $\infty$, gives an
[autohomeomorphism of infinite order](../../families/rigid-slot-compactifications/values/torsion-homeomorphism-group-false.md).
