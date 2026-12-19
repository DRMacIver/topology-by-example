---
name: 'One-point compactification of the sum with three slots of each type'
aliases: []
family: rigid-slot-compactifications
hypothesis: [inf-moving, moving, three, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.threeEach'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.threeEach], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  three: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
example: 'three slots of each type'
example_name: 'the compactified sum with three slots of each type'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with three slots of each type'
---
## Definition

The [one-point compactification](../../families/rigid-slot-compactifications/index.md) of the sum with three slots of each type.
