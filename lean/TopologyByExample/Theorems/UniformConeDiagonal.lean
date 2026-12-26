/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.TinyBundle050
import Mathlib.Tactic.TypeStar

/-!
# The diagonal of a uniform cone

The diagonal off the apex is a Gδ in the open square of the
positive cylinder. The apex pair is a zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

private theorem apex_gdelta : IsGδ ({apex} : Set (UniformCone X)) := by
  have he : ({apex} : Set (UniformCone X)) = height ⁻¹' {0} := by
    ext x
    cases x with
    | none => exact iff_of_true rfl rfl
    | some p =>
      exact iff_of_false (of_ne_apex p) (show p.2.val ≠ 0 from p.2.property.1.ne')
  rw [he]
  exact isClosed_singleton.isGδ.preimage continuous_height

private theorem cylinder_diagonal (h : IsGδ (diagonal X)) :
    IsGδ (diagonal (X × ConeHeight)) := by
  have he : diagonal (X × ConeHeight) =
      Prod.map Prod.fst Prod.fst ⁻¹' diagonal X ∩
      Prod.map Prod.snd Prod.snd ⁻¹' diagonal ConeHeight := by
    ext p
    exact Prod.ext_iff
  rw [he]
  exact (h.preimage (continuous_fst.prodMap continuous_fst)).inter
    (isClosed_diagonal.isGδ.preimage (continuous_snd.prodMap continuous_snd))

/-- A uniform cone has a Gδ diagonal exactly when the base does. -/
theorem gdeltaDiagonal_iff : IsGδ (diagonal (UniformCone X)) ↔ IsGδ (diagonal X) := by
  refine ⟨gdeltaDiagonal_of_injective continuous_base isEmbedding_base.injective, fun h ↦ ?_⟩
  have he : diagonal (UniformCone X) =
      Prod.map of of '' diagonal (X × ConeHeight) ∪
        (Prod.fst ⁻¹' {apex} ∩ Prod.snd ⁻¹' {apex}) := by
    ext ⟨z, w⟩
    constructor
    · rintro (rfl : z = w)
      cases z with
      | none => exact .inr ⟨rfl, rfl⟩
      | some p => exact .inl ⟨(p, p), rfl, rfl⟩
    · rintro (⟨⟨p, q⟩, (rfl : p = q), he⟩ | ⟨hz, hw⟩)
      · rw [← he]
        rfl
      · exact (show z = apex from hz).trans (show w = apex from hw).symm
  rw [he]
  exact (ClopenPatterns.isGδ_image_of_isOpenEmbedding
    (isOpenEmbedding_of.prodMap isOpenEmbedding_of) (cylinder_diagonal h)).union
    ((apex_gdelta.preimage continuous_fst).inter (apex_gdelta.preimage continuous_snd))

end TopologyByExample.UniformCone
