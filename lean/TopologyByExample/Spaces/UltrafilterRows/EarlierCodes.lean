/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRows.Cantor
public import TopologyByExample.Theorems.UltrafilterRows.Difference

/-!
# Using the extra rows under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

theorem segment_countable (ch : continuum.{0} = ℵ₁) (i : Stage) :
    (Iio i).Countable :=
  le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp ((small i).trans_eq ch))

/-- Above a single bound for a countable sequence and its code, the
ordinary closure test always works outside the seed. -/
theorem late (ch : continuum.{0} = ℵ₁) (s : ℕ → Points) :
    ∃ b : Stage, ∀ x : Points, x ∉ seed → b ≤ rank x → x ∈ closure (range s) →
      projection.symm x ∈ closure (projection ⁻¹' range s) := by
  obtain ⟨b, hb⟩ := bound ((countable_range (rank ∘ s)).insert (code s))
  refine ⟨b, fun x hx hr hs ↦ ?_⟩
  have ht : code s ∈ extra x := by
    refine ⟨(hb _ (mem_insert _ _)).trans_le hr, segment_countable ch _, ?_⟩
    rw [code.symm_apply_apply]
    exact ⟨hs, fun n ↦ (hb _ (mem_insert_of_mem _ (mem_range_self n))).trans_le hr⟩
  have hd := extra_mem hx ht
  rw [code.symm_apply_apply] at hd
  exact meets hd

theorem missed (ch : continuum.{0} = ℵ₁) {A : Set Refinement} (ha : A.Countable) :
    (projection ⁻¹' closure (projection '' A) \ closure A).Countable := by
  rcases A.eq_empty_or_nonempty with h | h
  · simp [h]
  obtain ⟨s, hs⟩ := (ha.image projection).exists_eq_range (h.image projection)
  obtain ⟨b, hb⟩ := late ch s
  have hc := seed_countable.union ((segment_countable ch b).preimage rank.injective)
  refine (hc.preimage projection.injective).mono ?_
  rintro x ⟨hx, hn⟩
  change projection x ∈ seed ∪ rank ⁻¹' Iio b
  refine or_iff_not_imp_left.mpr fun he ↦ ?_
  change rank (projection x) < b
  refine lt_of_not_ge fun hr ↦ ?_
  rw [hs] at hx
  have ht := hb _ he hr hx
  rw [← hs, preimage_image_eq _ projection.injective, projection.symm_apply_apply] at ht
  exact hn ht

/-- No enumeration of uncountable subsets is needed. -/
theorem almost (ch : continuum.{0} = ℵ₁) : AlmostClosure projection := by
  intro A
  obtain ⟨B, hb, hc, hd⟩ := CommonClosure.approximate projection.injective A
  refine (missed ch hc).mono fun x hx ↦ ?_
  exact ⟨hd hx.1, fun h ↦ hx.2 (closure_mono hb h)⟩

end

end TopologyByExample.UltrafilterRows
