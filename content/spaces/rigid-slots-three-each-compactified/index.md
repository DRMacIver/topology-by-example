---
name: 'One-point compactification of a rigid dendrite sum with positive bounded multiplicities, infinitely many at least two and some at least three'
aliases: []
family: rigid-slot-compactifications
hypothesis: [inf-moving, moving, three, bounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.threeEach'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.threeEach], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  three: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  bounded: 'by intro m; refine ⟨3, fun n ↦ ?_⟩; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.threeEach]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.threeEach]; omega'
example: 'three slots of each type'
example_name: 'the compactified sum with three slots of each type'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with three slots of each type'
---
## Definition

For each $n \in \mathbb{N}$ take $m(n) \in \mathbb{N}$ copies of the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) and form their disjoint sum. Every type occurs and the multiplicities are bounded. Infinitely many types occur at least twice and some type occurs at least three times.

Take the [one-point compactification](../../families/rigid-slot-compactifications/index.md) of this sum. The sum is open and the complements of its compact subsets form a neighbourhood base at $\infty$.

For example, take three copies of each type before compactifying.

## Description

The homeomorphism group is [uncountable](../../families/rigid-slot-compactifications/values/countable-homeomorphism-group-false.md) and [nonabelian](../../families/rigid-slot-compactifications/values/abelian-homeomorphism-group-false.md). Yet [every element has finite order](../../families/rigid-slot-compactifications/values/torsion-homeomorphism-group.md).
