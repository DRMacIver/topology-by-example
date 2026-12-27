/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleScale

/-!
# Thinning unbounded maps using a small dominating family

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- Under 𝔡 = ℵ₁ one can index a dominating family by the bounding ordinal. -/
theorem dominating_rows (hd : dominatingNumber = ℵ₁) :
    ∃ d : BoundingIndex → ℕ → ℕ, IsDominating (range d) := by
  have hb : boundingNumber = ℵ₁ :=
    le_antisymm (boundingNumber_le_dominatingNumber.trans_eq hd) aleph_one_le_boundingNumber
  obtain ⟨D, hu, hc⟩ := exists_dominating_cardinal_eq
  let e : BoundingIndex ≃ D :=
    Classical.choice (Cardinal.eq.mp (cardinal_boundingIndex.trans (hb.trans (hc.trans hd).symm)))
  refine ⟨fun i ↦ e i, fun g ↦ ?_⟩
  obtain ⟨f, hf, hg⟩ := hu g
  obtain ⟨a, ha⟩ := e.surjective ⟨f, hf⟩
  exact ⟨f, ⟨a, congrArg Subtype.val ha⟩, hg⟩

/-- An eventually unbounded family of increasing enumerations contains an
uncountable subfamily whose associated Michael space is Lindelöf. -/
theorem thin (hd : dominatingNumber = ℵ₁) {F : Set (ℕ → ℕ)}
    (hm : ∀ f ∈ F, StrictMono f) (hu : IsUnbounded F) :
    ∃ A : Family, A.members ⊆ F ∧ ¬A.members.Countable ∧ LindelofSpace A.space := by
  have hb : boundingNumber = ℵ₁ :=
    le_antisymm (boundingNumber_le_dominatingNumber.trans_eq hd) aleph_one_le_boundingNumber
  obtain ⟨d, hD⟩ := dominating_rows hd
  have hI (a : BoundingIndex) : Countable (Iio a) := mk_le_aleph0_iff.mp
    (lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex a).trans_eq hb))
  have step (a : BoundingIndex) : ∃ f ∈ F, ∀ b ≤ a, ¬f ≤ᶠ[atTop] d b := by
    have ht : (Iic a).Countable := by
      rw [← Iio_union_right]
      exact (to_countable _).union (countable_singleton _)
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (ht.image d)
    obtain ⟨f, hf, hfg⟩ : ∃ f ∈ F, ¬f ≤ᶠ[atTop] g := by
      by_contra! h
      exact hu ⟨g, h⟩
    exact ⟨f, hf, fun b hba h ↦ hfg (h.trans (hg _ (mem_image_of_mem d hba)))⟩
  choose f hf he using step
  let A : Family := ⟨range f, by rintro _ ⟨a, rfl⟩; exact hm _ (hf a)⟩
  refine ⟨A, range_subset_iff.mpr hf, ?_, A.lindelof_iff_bounds.mpr ?_⟩
  · intro hc
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable hc
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hD g
    exact he a a le_rfl ((hg (f a) (mem_range_self a)).trans ha)
  · intro g
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hD g
    refine (countable_range (fun i : Iio a ↦ f i)).mono ?_
    rintro _ ⟨⟨b, rfl⟩, h⟩
    have ht : f b ≤ᶠ[atTop] g := Eventually.of_forall h
    exact ⟨⟨b, lt_of_not_ge fun hab ↦ he b a hab (ht.trans ha)⟩, rfl⟩

end TopologyByExample.MichaelScale
