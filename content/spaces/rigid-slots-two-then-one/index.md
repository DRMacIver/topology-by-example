---
name: 'Rigid dendrite sum with a finite nonempty set of doubled types and one copy of every other type'
aliases: []
family: rigid-slot-sums
hypothesis: [ev-rigid, moving, le-two, bounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.twoThenOne'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  fixed: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.twoThenOne])'
example: 'two slots of the first type and one of each other type'
example_name: 'the sum with two slots of the first type and one of each other type'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with two slots of the first type and one of each other type'
---
## Definition

In the [family of rigid dendrite sums](../../families/rigid-slot-sums/index.md), take one or two copies of $D_{2n}$ for each $n\in\mathbb{N}$, doubling a finite nonempty set of types. Form their disjoint sum, so each copy is open and carries its original topology.

For example, take $m(0)=2$ and $m(n)=1$ for $n\ge 1$.

## Description

The two copies of any doubled type can be interchanged, so the space is [not rigid](../../families/rigid-slot-sums/values/rigid-false.md). Its [homeomorphism group is finite](../../families/rigid-slot-sums/values/finite-homeomorphism-group.md), since only finitely many types occur more than once.
