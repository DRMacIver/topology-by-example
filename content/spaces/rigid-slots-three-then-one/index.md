---
name: 'Rigid dendrite slots, three of the first type and one of each other type'
aliases: []
family: rigid-slot-sums
hypothesis: [ev-rigid, moving, three, bounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.threeThenOne'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeThenOne]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  three: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeThenOne]; split_ifs <;> omega'
  fixed: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeThenOne]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeThenOne]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.threeThenOne])'
example: 'three slots of the first type and one of each other type'
example_name: 'the sum with three slots of the first type and one of each other type'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with three slots of the first type and one of each other type'
---
## Definition

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with three slots of the first type and one of each other type.
