/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScalePreserve

/-!
# Countable exceptions along a dominating enumeration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

theorem countable_before (hd : dominatingNumber = ℵ₁) (a : BoundingIndex) :
    (Iio a).Countable := by
  have hb : boundingNumber = ℵ₁ :=
    le_antisymm (boundingNumber_le_dominatingNumber.trans_eq hd) aleph_one_le_boundingNumber
  exact le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((cardinal_initial_boundingIndex a).trans_eq hb))

/-- A countable initial segment of the enumeration has a common eventual bound. -/
theorem bound_to (hd : dominatingNumber = ℵ₁) (d : BoundingIndex → ℕ → ℕ)
    (a : BoundingIndex) : ∃ g, ∀ b ≤ a, d b ≤ᶠ[atTop] g := by
  have hc : (Iic a).Countable := by
    rw [← Iio_union_right]
    exact (countable_before hd a).union (countable_singleton a)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (hc.image d)
  exact ⟨g, fun b hb ↦ hg _ (mem_image_of_mem d hb)⟩

/-- The enumeration need not be monotone provided each term exceeds all
initial demands modulo the filter, one demand at a time. -/
theorem quick_family (hd : dominatingNumber = ℵ₁) {U : Filter ℕ} [U.NeBot]
    (hu : U ≤ atTop) {d : BoundingIndex → ℕ → ℕ} (hd' : IsDominating (range d))
    (f : BoundingIndex → ℕ → ℕ) (hm : ∀ a, StrictMono (f a))
    (hf : ∀ a, ∀ b ≤ a, ∀ᶠ n in U, d b n < f a n) :
    ∃ A : Family, A.members = range f ∧ ¬A.members.Countable ∧ A.FastAlong U := by
  let A : Family := ⟨range f, by rintro _ ⟨a, rfl⟩; exact hm a⟩
  refine ⟨A, rfl, ?_, ?_⟩
  · intro hc
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable hc
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hd' g
    have he := ((hg (f a) (mem_range_self a)).trans ha).filter_mono hu
    obtain ⟨n, hn, hn'⟩ := ((hf a a le_rfl).and he).exists
    exact hn.not_ge hn'
  intro g
  obtain ⟨_, ⟨b, rfl⟩, hb⟩ := hd' g
  refine ((countable_before hd b).image f).mono ?_
  rintro _ ⟨⟨a, rfl⟩, hn⟩
  refine ⟨a, mem_Iio.mpr (lt_of_not_ge fun hba ↦ hn ?_), rfl⟩
  filter_upwards [hf a b hba, hb.filter_mono hu] with n h₁ h₂
  exact h₂.trans_lt h₁

end TopologyByExample.MichaelScale
