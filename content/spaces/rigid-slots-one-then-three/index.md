---
name: 'Rigid dendrite sum with positive bounded multiplicities including one, infinitely many at least two and some at least three'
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

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs and the multiplicities are bounded. At least one type occurs once, infinitely many occur at least twice and some type occurs at least three times.

For example, take one copy of type $0$ and three of each remaining type.

## Description

The homeomorphism group is [uncountable](../../families/rigid-slot-sums/values/countable-homeomorphism-group-false.md) and [nonabelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md). Yet [every element has finite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group.md).
