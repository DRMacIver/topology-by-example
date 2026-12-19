---
name: 'One-point compactification of the sum with three slots of the first type and one of each other type'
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

The [one-point compactification](../../families/rigid-slot-compactifications/index.md) of the sum with three slots of the first type and one of each other type.
