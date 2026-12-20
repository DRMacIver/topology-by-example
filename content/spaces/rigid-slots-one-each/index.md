---
name: 'One rigid dendrite slot of each type'
aliases: []
family: rigid-slot-sums
hypothesis: [rigid-mult, ev-rigid, le-two, bounded, fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.oneEach'}
witness_proofs:
  rigid-mult: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  fixed: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneEach]⟩'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_pos (a := 0) (b := 1) (by simp [m, TopologyByExample.RigidSlots.oneEach]) (by simp [m, TopologyByExample.RigidSlots.oneEach]) (by decide)'
example: 'one slot of each type'
example_name: 'the sum with one slot of each type'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with one slot of each type'
---
## Definition

For each $n\in\mathbb{N}$ take one copy of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md).
Form the disjoint sum of all these copies, each open with its original topology.

## Description

Every autohomeomorphism preserves each type.
With only one copy of each rigid dendrite, the space is [rigid](../../families/rigid-slot-sums/values/rigid.md).
