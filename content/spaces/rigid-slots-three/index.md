---
name: 'Three rigid dendrite slots of one type'
aliases: []
family: rigid-slot-sums
hypothesis: [ev-rigid, moving, three, bounded, no-fixed, occupied, finitely-many, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.threeSlots'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeSlots]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeSlots]⟩'
  three: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeSlots]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeSlots]; split_ifs <;> omega'
  no-fixed: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeSlots]; split_ifs <;> omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeSlots]⟩'
  finitely-many: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeSlots]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.threeSlots])'
example: 'three slots of one type'
example_name: 'the sum with three slots of one type'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with three slots of one type'
---
## Definition

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with three slots of one type.
