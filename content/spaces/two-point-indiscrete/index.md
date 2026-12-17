---
name: Two-point indiscrete space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨(WithTopology.equiv Bool ⊤).symm false⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "⟨(WithTopology.equiv Bool ⊤).symm false, (WithTopology.equiv Bool ⊤).symm true, fun h ↦ Bool.false_ne_true ((WithTopology.equiv Bool ⊤).symm.injective h)⟩"}
lean:
  type: TopologyByExample.SampleTrivialResolutions.TwoPointIndiscrete
  module: TopologyByExample.Theorems.SampleTrivialResolutions
forms:
  subject: the two-point indiscrete space
---
## Definition

The two-point set $\{0, 1\}$ equipped with the indiscrete topology $\{\emptyset, \{0, 1\}\}$.

## Description

Unlike larger indiscrete spaces, the two-point indiscrete space is uniquely homogeneous and has an abelian homeomorphism group isomorphic to $\mathbb{Z}/2\mathbb{Z}$, while remaining finite, indiscrete, and not scattered.
