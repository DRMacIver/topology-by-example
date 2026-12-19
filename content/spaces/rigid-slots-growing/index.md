---
name: 'Rigid dendrite sum with unbounded multiplicities all at least two'
aliases: []
family: rigid-slot-sums
hypothesis: [inf-moving, moving, three, unbounded, no-fixed, occupied, everywhere, two-slots]
witness: {m: 'TopologyByExample.RigidSlots.growing'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.growing], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  three: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  unbounded: 'by intro m K; refine ⟨K, ?_⟩; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
  no-fixed: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
  two-slots: 'by intro m; exact TopologyByExample.RigidSlots.two_slots_of_two_le (n := 0) (by simp [m, TopologyByExample.RigidSlots.growing])'
example: '$n+2$ slots of the $n$-th type'
example_name: 'the sum with $n+2$ slots of the $n$-th type'
order: 10
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Family
forms:
  subject: 'the sum with $n+2$ slots of the $n$-th type'
---
## Definition

For each $n\in\mathbb{N}$ take the [rigid dendrite of type $n$](../../families/rigid-slot-sums/index.md) with multiplicity $m(n)$.
Let every $m(n)$ be at least two and the multiplicities be unbounded. For example, take $m(n)=n+2$.
Form the disjoint sum of all these copies, each open with its original topology.

## Description

Cycling the copies of each type simultaneously gives an
[autohomeomorphism of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md).
