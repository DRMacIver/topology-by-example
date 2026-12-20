---
name: 'One-point compactification of a rigid dendrite sum with multiplicities one or two and infinitely many doubled types'
aliases: []
family: rigid-slot-compactifications
hypothesis: [inf-moving, moving, le-two, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.twoEach'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.twoEach], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoEach]⟩'
  le-two: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.twoEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.twoEach]; omega'
example: 'two slots of each type'
example_name: 'the compactified sum with two slots of each type'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with two slots of each type'
---
## Definition

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs once or twice and infinitely many occur twice.

Take the [one-point compactification](../../families/rigid-slot-compactifications/index.md) of this sum. The sum is open and the complements of its compact subsets form a neighbourhood base at $\infty$.

For example, take two copies of each type before compactifying.

## Description

The homeomorphism group is [uncountable](../../families/rigid-slot-compactifications/values/countable-homeomorphism-group-false.md) and [abelian](../../families/rigid-slot-compactifications/values/abelian-homeomorphism-group.md). Every autohomeomorphism [has a fixed point](../../families/rigid-slot-compactifications/values/homeomorphism-fixed-point-property.md).
