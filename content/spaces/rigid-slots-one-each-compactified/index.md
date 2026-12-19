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

For each $n\in\mathbb{N}$ take one copy of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md).
Form the disjoint sum of all these copies, each open with its original topology.
Take its [one-point compactification](../../families/rigid-slot-compactifications/index.md).
A neighbourhood base at the added point $\infty$ consists of the complements of finite unions of whole copies.
Indeed, each such union is compact, and any compact subset of the sum meets only finitely
many copies since the copies form an open cover.

## Description

Every autohomeomorphism fixes $\infty$ and preserves each type.
With only one copy of each rigid dendrite, the space is [rigid](../../families/rigid-slot-compactifications/values/rigid.md).
