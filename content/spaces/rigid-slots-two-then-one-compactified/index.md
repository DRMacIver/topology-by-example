---
name: 'One-point compactification of a rigid dendrite sum with a finite nonempty set of doubled types and one copy of every other type'
aliases: []
family: rigid-slot-compactifications
hypothesis: [ev-rigid, moving, le-two, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.twoThenOne'}
witness_proofs:
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoThenOne]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoThenOne]; split_ifs <;> omega'
example: 'two slots of the first type and one of each other type'
example_name: 'the compactified sum with two slots of the first type and one of each other type'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with two slots of the first type and one of each other type'
---
## Definition

Take the [one-point compactification](../../families/rigid-slot-compactifications/index.md)
of a [rigid dendrite sum](../rigid-slots-two-then-one/index.md) in which every type occurs once or twice and the set of doubled types is finite and nonempty. For example, double just type $0$.
Keep the open sets of the sum. A neighbourhood base at the new point $\infty$ consists of the complements of compact closed subsets of the sum.

## Description

The two copies of any doubled type can be interchanged, so the space is [not rigid](../../families/rigid-slot-compactifications/values/rigid-false.md). Its [homeomorphism group is finite](../../families/rigid-slot-compactifications/values/finite-homeomorphism-group.md), since only finitely many types occur more than once.
