---
name: 'Rigid dendrite slots, two of the first type and one of each other type'
aliases: []
family: rigid-slot-sums
hypothesis: [ev-rigid, moving, le-two, bounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.twoThenOne'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  fixed: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.twoThenOne])'
example: 'two slots of the first type and one of each other type'
example_name: 'the sum with two slots of the first type and one of each other type'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with two slots of the first type and one of each other type'
---
## Definition

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with two slots of the first type and one of each other type.
