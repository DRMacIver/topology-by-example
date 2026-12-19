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

The [sum of rigid dendrite slots](../../families/rigid-slot-sums/index.md) with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$.
