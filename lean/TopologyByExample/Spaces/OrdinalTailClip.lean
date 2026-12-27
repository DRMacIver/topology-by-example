/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailBasic
public import TopologyByExample.Spaces.ThinBranchPool

/-!
# Truncating a tail at a bounded cut

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

/-- Tails with bounded first letter. -/
def starts (b : I) : Set (Set (WithTop I)) := tail '' Iic b

/-- Retain all coordinates below the cut and read the top value thereafter. -/
def above (b : I) (i : WithTop I) := if i < (b : WithTop I) then i else ⊤

theorem above_top (b : I) : above b ⊤ = ⊤ := ite_eq_right (not_lt.mpr le_top)

theorem above_tail (a b : I) : above b ⁻¹' tail a = tail (min a b) := by
  ext i
  simp only [mem_preimage, above, tail, mem_Ici, WithTop.coe_min, min_le_iff]
  split
  · rename_i hi
    exact (or_iff_left hi.not_ge).symm
  · rename_i hi
    exact iff_of_true le_top (Or.inr (le_of_not_gt hi))

theorem clip_mem (b : I) (x : Space I) : above b ⁻¹' x.val ∈ span (starts b) := by
  obtain ⟨L, he⟩ := x.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact span_zero
  | cons t L ih =>
    obtain ⟨a, ha⟩ := t.mem
    rw [ThinBranch.add, ← ha, preimage_symmDiff, above_tail]
    exact span_difference (F := starts b) _ (span_contains ⟨_, min_le_right _ _, rfl⟩) _ ih

theorem starts_sub (b : I) : starts b ⊆ tails I :=
  image_subset_range _ _

theorem starts_span (b : I) : span (starts b) ⊆ span (tails I) :=
  span_mono (starts_sub b)

/-- The canonical retraction as a point of the whole group. -/
def clip (b : I) (x : Space I) : Space I :=
  ⟨above b ⁻¹' x.val, starts_span b (clip_mem b x)⟩

theorem clip_settled (b : I) (x : Space I) : Settled (clip b x).val b := by
  intro i hi
  change above b (i : WithTop I) ∈ x.val ↔ above b ⊤ ∈ x.val
  rw [above_top, above, ite_eq_right (not_lt.mpr (WithTop.coe_le_coe.mpr hi))]

theorem clip_eq {b : I} {x : Space I} (h : Settled x.val b) : clip b x = x := by
  apply Row.ext
  ext i
  change above b i ∈ x.val ↔ i ∈ x.val
  cases i with
  | top => rw [above_top]
  | coe i =>
    rw [above]
    split
    · exact Iff.rfl
    · rename_i hn
      exact (h i (WithTop.coe_le_coe.mp (le_of_not_gt hn))).symm

theorem Settled.bounded {b : I} {x : Space I} (h : Settled x.val b) :
    x.val ∈ span (starts b) := by
  rw [← clip_eq h]
  exact clip_mem b x

end TopologyByExample.OrdinalTail
