---
name: 'Rigid dendrite sum with bounded multiplicities all at least two and some at least three'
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

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs at least twice and some type occurs at least three times. The multiplicities are bounded.

For example, take three copies of each type.

## Description

The homeomorphism group is [uncountable](../../families/rigid-slot-sums/values/countable-homeomorphism-group-false.md) and [nonabelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md). Yet [every element has finite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group.md).
