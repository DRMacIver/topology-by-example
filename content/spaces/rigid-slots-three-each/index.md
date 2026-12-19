---
name: 'Three rigid dendrite slots of each type'
aliases: []
family: rigid-slot-sums
hypothesis: [inf-moving, moving, three, bounded, no-fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.threeEach'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.threeEach], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  three: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
  no-fixed: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.threeEach])'
example: 'three slots of each type'
example_name: 'the sum with three slots of each type'
order: 8
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with three slots of each type'
---
## Definition

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with three slots of each type.
