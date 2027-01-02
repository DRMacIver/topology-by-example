/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Vendor.TallIdealPart01

/-!
# The Katětov order on ideals of times

For positive timing rules the direction of implication will be the
direction of a map on the sets of times. It is useful to allow arbitrary
maps, including maps with infinite fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- Katětov reducibility. A map from the times for J to the times for I
takes every J-positive set to an I-positive set. -/
def Below (I J : Set (Set ℕ)) : Prop :=
  ∃ f : ℕ → ℕ, ∀ s ∈ I, f ⁻¹' s ∈ J

/-- The finite-set ideal. Its positive sets give the α₄ timing rule. -/
def fin : Set (Set ℕ) := {s | s.Finite}

variable {I J K : Set (Set ℕ)}

/-- The finite sets form a proper ideal. -/
theorem law_fin : Law fin :=
  ⟨infinite_univ, fun hs ht ↦ Set.Finite.subset ht hs, Set.Finite.union, id⟩

/-- The Katětov order is reflexive. -/
theorem Below.refl (I : Set (Set ℕ)) : Below I I := ⟨id, fun _ h ↦ h⟩

/-- Katětov reductions compose. -/
theorem Below.trans (h : Below I J) (g : Below J K) : Below I K := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨k, hk⟩ := g
  exact ⟨f ∘ k, fun s hs ↦ hk _ (hf s hs)⟩

/-- Fin is below every ideal containing the finite sets. -/
theorem fin_below (hi : Law I) : Below fin I := ⟨id, fun _ h ↦ hi.finite h⟩

/-- Nonreducibility is a selection principle on images. -/
theorem not_below_iff (hi : Law I) (hj : Law J) :
    ¬ Below I J ↔ ∀ f : ℕ → ℕ, ∃ H ∉ J, f '' H ∈ I := by
  constructor
  · intro h f
    obtain ⟨s, hs⟩ := not_forall.mp (show ¬ ∀ s ∈ I, f ⁻¹' s ∈ J from fun he ↦ h ⟨f, he⟩)
    obtain ⟨hI, hJ⟩ := not_imp.mp hs
    exact ⟨_, hJ, hi.lower (image_preimage_subset f s) hI⟩
  rintro h ⟨f, hf⟩
  obtain ⟨H, hJ, hI⟩ := h f
  exact hJ (hj.lower (subset_preimage_image f H) (hf _ hI))

/-- Tallness says precisely that an ideal is strictly above Fin. -/
theorem tall_iff (hi : Law I) : Tall I ↔ ¬ Below I fin := by
  rw [not_below_iff hi law_fin]
  constructor
  · intro h f
    by_cases hf : (range f).Finite
    · exact ⟨univ, infinite_univ, by rw [image_univ]; exact hi.finite hf⟩
    obtain ⟨t, ht, ht', htI⟩ := h _ hf
    refine ⟨f ⁻¹' t, ?_, hi.lower (image_preimage_subset f t) htI⟩
    intro hn
    exact ht' ((show (f ⁻¹' t).Finite from hn).image f |>.subset
      (image_preimage_eq_of_subset ht).symm.subset)
  intro h s hs
  let e := hs.natEmbedding s
  let f (n : ℕ) := (e n).val
  obtain ⟨H, hH, hi⟩ := h f
  exact ⟨_, image_subset_iff.mpr fun i _ ↦ (e i).property,
    (show H.Infinite from hH).image (Subtype.val_injective.comp e.injective).injOn, hi⟩

end TopologyByExample.Alpha.Timing
