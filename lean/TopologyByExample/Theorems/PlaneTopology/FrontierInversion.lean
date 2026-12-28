/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TauCetiPlane.Analysis.Normed.Field.Inversion
public import Mathlib.Analysis.Normed.Field.Lemmas
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Complements under inversion

Inverting a planar domain about an omitted point and adjoining the origin
turns the complement into the image of the punctured complement. We give
the set identity and the relevant homeomorphism in any normed division ring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- Deleting a closed set gives an open subspace. -/
theorem isOpenEmbedding_inclusion_sdiff_closed {X : Type*} [TopologicalSpace X]
    {S D : Set X} (hD : IsClosed D) :
    IsOpenEmbedding (Set.inclusion (sdiff_subset : S \ D ⊆ S)) := by
  have hop : IsOpen ((Subtype.val : S → X) ⁻¹' (S \ D)) := by
    have he : (Subtype.val : S → X) ⁻¹' (S \ D) = Subtype.val ⁻¹' Dᶜ := by
      ext x
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨x.property, h⟩⟩
    rw [he]
    exact hD.isOpen_compl.preimage continuous_subtypeVal
  exact IsOpenEmbedding.inclusion sdiff_subset hop

variable {𝕜 : Type*} [NormedDivisionRing 𝕜] {S U : Set 𝕜} {q : 𝕜}

/-- Restricted to a set avoiding the centre, inversion is a homeomorphism
onto its image. -/
noncomputable def inversionHomeomorph (hq : q ∉ S) :
    S ≃ₜ ((fun z : 𝕜 ↦ (z - q)⁻¹) '' S) where
  toFun x := ⟨_, mem_image_of_mem _ x.property⟩
  invFun y := ⟨q + (y : 𝕜)⁻¹, (TauCeti.bijOn_add_inv_image_inv_sub S).mapsTo y.property⟩
  left_inv x := Subtype.ext (by simp)
  right_inv y := Subtype.ext (by simp)
  continuous_toFun := ((continuous_subtypeVal.sub continuous_const).inv₀
    (fun x ↦ sub_ne_zero.mpr (ne_of_mem_of_not_mem x.property hq))).subtype_mk _
  continuous_invFun := (continuous_const.add (continuous_subtypeVal.inv₀ (by
    rintro ⟨_, x, hx, rfl⟩
    exact inv_ne_zero (sub_ne_zero.mpr (ne_of_mem_of_not_mem hx hq))))).subtype_mk _

/-- The complement of a domain inverted with infinity included is the
inverted complement with the centre deleted. -/
theorem compl_insert_zero_image_inv_sub :
    (insert 0 ((fun z : 𝕜 ↦ (z - q)⁻¹) '' U))ᶜ =
      (fun z : 𝕜 ↦ (z - q)⁻¹) '' (Uᶜ \ {q}) := by
  ext w
  simp only [TauCeti.image_inv_sub_eq_preimage_add_inv, mem_compl_iff, mem_insert_iff,
    mem_preimage, not_or, mem_sdiff, mem_singleton_iff, add_eq_left, inv_eq_zero, and_comm]

end TopologyByExample
