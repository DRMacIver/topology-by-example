---
name: 'One-point compactification of a rigid dendrite sum with positive multiplicities eventually equal to one and some at least three'
aliases: []
family: rigid-slot-compactifications
hypothesis: [ev-rigid, moving, three, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.threeThenOne'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeThenOne]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  three: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeThenOne]; split_ifs <;> omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeThenOne]; split_ifs <;> omega'
example: 'three slots of the first type and one of each other type'
example_name: 'the compactified sum with three slots of the first type and one of each other type'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with three slots of the first type and one of each other type'
---
## Definition

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs. All but finitely many occur just once and some type occurs at least three times.

Take the [one-point compactification](../../families/rigid-slot-compactifications/index.md) of this sum. The sum is open and the complements of its compact subsets form a neighbourhood base at $\infty$.

For example, take three copies of type $0$ and one of each remaining type before compactifying.

## Description

The homeomorphism group is [finite](../../families/rigid-slot-compactifications/values/finite-homeomorphism-group.md) and [nonabelian](../../families/rigid-slot-compactifications/values/abelian-homeomorphism-group-false.md). Every autohomeomorphism [has a fixed point](../../families/rigid-slot-compactifications/values/homeomorphism-fixed-point-property.md).
