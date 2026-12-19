---
name: 'Rigid dendrite slots, one of the first type and $n+2$ of the $n$-th type for $n\ge1$'
aliases: []
family: rigid-slot-sums
hypothesis: [inf-moving, moving, three, unbounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.oneThenGrowing'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.oneThenGrowing], by omega⟩'
  moving: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.oneThenGrowing]⟩'
  three: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.oneThenGrowing]⟩'
  unbounded: 'by intro m K; refine ⟨K, ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneThenGrowing]; split_ifs <;> omega'
  fixed: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneThenGrowing]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneThenGrowing]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneThenGrowing]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_pos (a := 0) (b := 1) (by simp [m, TopologyByExample.RigidSlots.oneThenGrowing]) (by simp [m, TopologyByExample.RigidSlots.oneThenGrowing]) (by decide)'
example: 'one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$'
example_name: 'the sum with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$'
order: 11
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$'
---
## Definition

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs and at least one occurs just once. The multiplicities are unbounded.

For example, take one copy of type $0$ and $n+2$ copies of type $n$ for $n \ge 1$.

## Description

The homeomorphism group is [uncountable](../../families/rigid-slot-sums/values/countable-homeomorphism-group-false.md) and [nonabelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md). It [contains an element of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md).
