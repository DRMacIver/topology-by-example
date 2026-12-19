---
name: 'One-point compactification of the sum with two slots of the first type and one of each other type'
aliases: []
family: rigid-slot-compactifications
hypothesis: [ev-rigid, moving, le-two, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.twoThenOne'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
example: 'two slots of the first type and one of each other type'
example_name: 'the compactified sum with two slots of the first type and one of each other type'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with two slots of the first type and one of each other type'
---
## Definition

The [one-point compactification](../../families/rigid-slot-compactifications/index.md) of the sum with two slots of the first type and one of each other type.
