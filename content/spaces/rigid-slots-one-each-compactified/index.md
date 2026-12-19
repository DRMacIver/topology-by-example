---
name: 'One-point compactification of the sum with one slot of each type'
aliases: []
family: rigid-slot-compactifications
hypothesis: [rigid-mult, ev-rigid, le-two, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.oneEach'}
witness_proofs:
  rigid-mult: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  ev-rigid: 'by intro m; refine ⟨1, fun n hn ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.oneEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.oneEach]; omega'
example: 'one slot of each type'
example_name: 'the compactified sum with one slot of each type'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with one slot of each type'
---
## Definition

The [one-point compactification](../../families/rigid-slot-compactifications/index.md) of the sum with one slot of each type.
