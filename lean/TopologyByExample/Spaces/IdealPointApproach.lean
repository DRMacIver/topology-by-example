/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointColumn

/-!
# Approximating a prescribed limit by valid labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

namespace Block

/-- A column with any prescribed finite initial segment of the marked
labels occurs on every block of ranks. -/
theorem column (B : Block) (n : ℕ) : Nonempty (Column B n) := by
  obtain ⟨f, hf, hs⟩ := B.helpers
  let g (i : ℕ) := (f i).val
  have hg (i : ℕ) : rank (g i) = B.r i := hf i
  have hd : ∀ d ∈ initial n ∪ range g, rank d < B.top ∧ RankedIdeal.Valid d := by
    rintro _ (⟨i, _, rfl⟩ | ⟨i, rfl⟩)
    · exact ⟨(B.high 0).trans (B.below 0), mark_valid RankedIdeal.rich i⟩
    exact ⟨(hg i).trans_lt (B.below i), (f i).property⟩
  obtain ⟨b, hb, hb'⟩ := admit_at ((initial_finite n).countable.union (countable_range g))
    hd (fun b _ ↦ sparse_union (initial_finite n) (hs b))
  have hv (i : ℕ) : ∀ d ∈ g '' Iio i, rank d < B.r i ∧ RankedIdeal.Valid d := by
    rintro _ ⟨j, hj, rfl⟩
    exact ⟨(hg j).trans_lt (B.mono hj), (f j).property⟩
  choose x hx he using fun i ↦ finite_admit (B.high i) n ((finite_Iio i).image g) (hv i)
  have ht (i j : ℕ) (h : i < j) : (f i).val ∈ supp (x j).val := by
    rw [he]
    exact Or.inr (mem_image_of_mem g (mem_Iio.mpr h))
  refine ⟨⟨x, b, hx, hb, fun i ↦ (he i).symm ▸ subset_union_left,
    small_tail hf hx ht, fun d ↦ ?_⟩⟩
  by_cases h : d ∈ range g
  · obtain ⟨j, rfl⟩ := h
    filter_upwards [eventually_gt_atTop j] with i hi
    exact ((code_true _ _).mpr (ht j i hi)).trans
      ((code_true _ _).mpr (hb'.symm ▸ (Or.inr (mem_range_self j) : g j ∈ _ ∪ range g))).symm
  refine Eventually.of_forall fun i ↦ ?_
  rw [Bool.eq_iff_iff, code_true, code_true, he, hb', mem_union, mem_union]
  exact or_congr Iff.rfl ⟨fun h' ↦ image_subset_range _ _ h', fun hh ↦ (h hh).elim⟩

end Block

end Ranked

end TopologyByExample.IdealPoint
