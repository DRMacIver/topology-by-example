/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.Banach.Covariant.Orthogonal

/-!
# Uniform Hilbert embeddability and unitary representability

The affine group of the tree shear action answers TBE-OP-1549 in the
negative. A complex unitary representation embedding would give a real
orthogonal one by restriction of scalars.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology
open TopologyByExample.Banach
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Resolved.UniformHilbert

/-- A metrizable group can embed uniformly in a real Hilbert space
for the left uniformity without being unitarily representable. -/
theorem op1549 : ¬ MegrelishviliMetricGroupUnifInHilbertIsUnitarilyRep := by
  intro h
  obtain ⟨G, hG, hT, ht, hm, hu, hn⟩ := exists_uniform_hilbert_not_orthogonal
  obtain ⟨H, hH, hC, ρ, hc, ⟨_, h₁, hmul⟩, he⟩ := h G ht inferInstance hm hu
  let := InnerProductSpace.rclikeToReal ℂ H
  have hi := IsEmbedding.subtypeVal.comp he
  let σ : StrongLinearAction G H :=
    { act := fun g ↦
        { toFun := (ρ g).val
          map_add' := (ρ g).property.1
          map_smul' := fun a x ↦ (ρ g).property.2.1 a x
          norm_map' := (ρ g).property.2.2.2 }
      one_act := h₁
      mul_act := hmul
      continuous_act := fun x ↦ (continuous_apply x).comp hi.continuous }
  exact hn H σ hi

end TopologyByExample.OpenProblems.Resolved.UniformHilbert
