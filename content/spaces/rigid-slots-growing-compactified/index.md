---
name: 'One-point compactification of the sum with $n+2$ slots of the $n$-th type'
aliases: []
family: rigid-slot-compactifications
hypothesis: [inf-moving, moving, three, unbounded, occupied, everywhere]
witness: {m: 'TopologyByExample.RigidSlots.growing'}
witness_proofs:
  inf-moving: 'by intro m; exact Set.infinite_of_forall_exists_gt fun a ↦ ⟨a + 1, by simp [m, TopologyByExample.RigidSlots.growing], by omega⟩'
  moving: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  three: 'by intro m; exact ⟨1, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  unbounded: 'by intro m K; refine ⟨K, ?_⟩; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
  occupied: 'by intro m; exact ⟨0, by simp [m, TopologyByExample.RigidSlots.growing]⟩'
  everywhere: 'by intro m n; simp only [m, TopologyByExample.RigidSlots.growing]; omega'
example: '$n+2$ slots of the $n$-th type'
example_name: 'the compactified sum with $n+2$ slots of the $n$-th type'
order: 6
construction: base
lean:
  module: TopologyByExample.Spaces.RigidSlots.Compact
forms:
  subject: 'the compactified sum with $n+2$ slots of the $n$-th type'
---
## Definition

The [one-point compactification](../../families/rigid-slot-compactifications/index.md) of the sum with $n+2$ slots of the $n$-th type.
