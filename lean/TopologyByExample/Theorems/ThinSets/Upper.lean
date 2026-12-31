/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.ThinSets.Principle
import TopologyByExample.Cardinals.StandardDominatingOne

/-!
# Almost upper bounds for countable thin sets

If fewer than 𝔟 rows are tested, all the finite intersections with a given
sequence of thin sets lie below one eventual bound. Trimming each member of
the sequence by this bound leaves a thin union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ThinSets

open Set Filter Cardinal CardinalCharacteristics

/-- A single eventual bound for a sequence of functions of length `ω₁`. -/
theorem exists_bound (hb : ℵ₁ < boundingNumber) (f : OmegaOne → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ i, f i ≤ᶠ[atTop] g := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range f)
    (mk_range_le.trans_lt (Cardinals.Standard.mk_omegaOne.trans_lt hb))
  exact ⟨g, fun i ↦ hg _ (mem_range_self i)⟩

/-- Countable thin sets form a P-ideal when the bounding number exceeds `ℵ₁`. -/
theorem upper (hb : ℵ₁ < boundingNumber) (R : OmegaOne → Set OmegaOne)
    (a : Set (Set OmegaOne)) (ha : a.Countable)
    (ht : ∀ s ∈ a, s.Countable ∧ RowThin R s) :
    ∃ d : Set OmegaOne, d.Countable ∧ RowThin R d ∧ ∀ s ∈ a, (s \ d).Finite := by
  rcases a.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, countable_empty, fun _ ↦ by simp, by simp⟩
  obtain ⟨s, rfl⟩ := ha.exists_eq_range hne
  have hs (n) := ht _ (mem_range_self (f := s) n)
  have hu : (⋃ n, s n).Countable := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.mp hu
  have h (i n) : ∃ k : ℕ, ∀ x ∈ s n ∩ R i, e x ≤ k := by
    obtain ⟨k, hk⟩ := (((hs n).2 i).image e).bddAbove
    exact ⟨k, fun x hx ↦ hk (mem_image_of_mem _ hx)⟩
  choose f hf using h
  obtain ⟨g, hg⟩ := exists_bound hb f
  let d := ⋃ n, {x ∈ s n | g n < e x}
  refine ⟨d, hu.mono (iUnion_mono fun _ _ hx ↦ hx.1), fun i ↦ ?_, ?_⟩
  · obtain ⟨m, hm⟩ := eventually_atTop.1 (hg i)
    refine ((finite_Iio m).biUnion (t := fun n ↦ s n ∩ R i)
      (fun n _ ↦ (hs n).2 i)).subset ?_
    rintro x ⟨hx, hi⟩
    obtain ⟨n, hn, hnx⟩ := mem_iUnion.1 hx
    exact mem_biUnion (lt_of_not_ge fun hmn ↦
      hnx.not_ge ((hf i n x ⟨hn, hi⟩).trans (hm n hmn))) ⟨hn, hi⟩
  · rintro _ ⟨n, rfl⟩
    refine (finite_image_iff (he.mono (sdiff_subset.trans (subset_iUnion s n)))).mp
      ((finite_Iic (g n)).subset ?_)
    rintro _ ⟨x, hx, rfl⟩
    exact le_of_not_gt fun hlt ↦ hx.2 (mem_iUnion.mpr ⟨n, hx.1, hlt⟩)

end TopologyByExample.ThinSets
