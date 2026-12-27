/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleFrequent

/-!
# Covering countably many exceptional slices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For a Menger second factor, finite selections may leave countably many
exceptional slices. The exceptions can depend on the sequence of covers. -/
theorem menger_except (h : Wins .point .fin .sequence Y)
    (step : ∀ U : ℕ → Set (Set (X × Y)), (∀ n, IsOpenCover (U n)) →
      ∃ (E : Set X) (F : ∀ n, Finset (U n)), E.Countable ∧
        ∀ x ∉ E, ∀ y, ∃ n, ∃ i ∈ F n, (x, y) ∈ i.val) :
    Wins .point .fin .sequence (X × Y) := by
  classical
  refine menger_iff_selection.mpr fun U hu ↦ ?_
  have hn : Nonempty (X × Y) := (hu 0).toIsCover.nonempty_type
  have : Nonempty X := hn.map Prod.fst
  obtain ⟨E, F, he, hf⟩ := step U hu
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp he
  have hs (k : ℕ) : ∃ G : ∀ n, Finset (U n), ∀ y, ∃ᶠ n in atTop,
      ∃ i ∈ G n, (e k, y) ∈ i.val := by
    refine select_often h (ι := fun n ↦ U n)
      (fun n i ↦ (fun y ↦ (e k, y)) ⁻¹' i.val) ?_ ?_
    · exact fun n i ↦ ((hu n).isOpen _ i.property).preimage
        (continuous_const.prodMk continuous_id)
    intro n y
    obtain ⟨W, hw, hp⟩ := (hu n).covers (e k, y)
    exact ⟨⟨W, hw⟩, hp⟩
  choose G hg using hs
  let T n := (F n ∪ (Finset.range (n + 1)).biUnion (fun k ↦ G k n)).image Subtype.val
  have ht : ∀ n, (T n : Set (Set (X × Y))) ⊆ U n := by
    intro n W hw
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hw
    exact i.property
  refine ⟨T, ht, isOpenCover_iUnion_selections hu T ht ?_⟩
  rintro ⟨x, y⟩
  by_cases hx : x ∈ E
  · obtain ⟨k, rfl⟩ := he hx
    obtain ⟨n, hn, i, hi, ht⟩ := frequently_atTop.mp (hg k y) k
    exact ⟨n, _, Finset.mem_image.mpr ⟨i, Finset.mem_union_right _
      (Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hi⟩), rfl⟩, ht⟩
  obtain ⟨n, i, hi, ht⟩ := hf x hx y
  exact ⟨n, _, Finset.mem_image.mpr ⟨i, Finset.mem_union_left _ hi, rfl⟩, ht⟩

end TopologyByExample.MichaelScale
