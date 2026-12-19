---
name: 'Rigid dendrite slots, one of the first type and three of each other type'
aliases: []
family: rigid-slot-sums
hypothesis: [inf-moving, moving, three, bounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.oneThenThree'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.oneThenThree], by omega⟩'
  moving: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.oneThenThree]⟩'
  three: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.oneThenThree]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneThenThree]; split_ifs <;> omega'
  fixed: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneThenThree]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneThenThree]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneThenThree]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_pos (a := 0) (b := 1) (by simp [m, TopologyByExample.RigidSlots.oneThenThree]) (by simp [m, TopologyByExample.RigidSlots.oneThenThree]) (by decide)'
example: 'one slot of the first type and three of each other type'
example_name: 'the sum with one slot of the first type and three of each other type'
order: 9
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with one slot of the first type and three of each other type'
---
## Definition

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with one slot of the first type and three of each other type.
