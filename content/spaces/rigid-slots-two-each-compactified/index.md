---
name: 'One-point compactification of the sum with two slots of each type'
aliases: []
family: rigid-slot-compactifications
hypothesis: [inf-moving, moving, le-two, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.twoEach'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.twoEach], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoEach]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
example: 'two slots of each type'
example_name: 'the compactified sum with two slots of each type'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with two slots of each type'
---
## Definition

The [one-point compactification](../../families/rigid-slot-compactifications/index.md) of the sum with two slots of each type.
