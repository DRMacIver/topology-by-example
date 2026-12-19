---
name: 'Rigid dendrite sum with multiplicities one or two, with at least one single type and infinitely many doubled types'
aliases: []
family: rigid-slot-sums
hypothesis: [inf-moving, moving, le-two, bounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.oneThenTwo'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.oneThenTwo], by omega⟩'
  moving: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.oneThenTwo]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneThenTwo]; split_ifs <;> omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneThenTwo]; split_ifs <;> omega'
  fixed: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneThenTwo]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneThenTwo]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneThenTwo]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_pos (a := 0) (b := 1) (by simp [m, TopologyByExample.RigidSlots.oneThenTwo]) (by simp [m, TopologyByExample.RigidSlots.oneThenTwo]) (by decide)'
example: 'one slot of the first type and two of each other type'
example_name: 'the sum with one slot of the first type and two of each other type'
order: 7
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with one slot of the first type and two of each other type'
---
## Definition

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs once or twice. At least one occurs once and infinitely many occur twice.

For example, take one copy of type $0$ and two of each remaining type.

## Description

The homeomorphism group is [uncountable](../../families/rigid-slot-sums/values/countable-homeomorphism-group-false.md) and [abelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group.md). Every autohomeomorphism [has a fixed point](../../families/rigid-slot-sums/values/homeomorphism-fixed-point-property.md).
