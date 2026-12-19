---
name: 'Two rigid dendrite slots of each type'
aliases: []
family: rigid-slot-sums
hypothesis: [inf-moving, moving, le-two, bounded, no-fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.twoEach'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.twoEach], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoEach]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  no-fixed: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.twoEach])'
example: 'two slots of each type'
example_name: 'the sum with two slots of each type'
order: 6
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with two slots of each type'
---
## Definition

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with two slots of each type.
