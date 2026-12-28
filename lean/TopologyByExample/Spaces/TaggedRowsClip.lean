/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsLevels

/-!
# Clipping at an ordinary coordinate

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


theorem cut_twice (d : D) (a b : I) : A.part d a ∩ mask D b = A.part d (min a b) := by
  ext i
  rcases i with i | i
  · simp only [mem_inter_iff, part_inl, mask_inl, lt_min_iff, and_assoc]
  simp only [mem_inter_iff, part_inr, false_and]

theorem cut_of_generator {s : Set (I ⊕ D)} (hs : s ∈ A.generators) (b : I) :
    s ∩ mask D b ∈ A.starts b := by
  rcases hs with ⟨d, rfl⟩ | ⟨d, a, rfl⟩
  · exact ⟨d, b, le_rfl, rfl⟩
  exact ⟨d, min a b, min_le_right _ _, (A.cut_twice d a b).symm⟩

theorem cut_mem (x : A.Space) (b : I) : x.val ∩ mask D b ∈ span (A.starts b) := by
  obtain ⟨L, he⟩ := x.mem
  rw [← he]
  clear he
  induction L with
  | nil => exact (empty_inter _).symm ▸ span_zero
  | cons y ys ih =>
    have h : add (y :: ys) ∩ mask D b = (y.val ∩ mask D b) ∆ (add ys ∩ mask D b) := by
      ext i
      simp only [add, mem_inter_iff, mem_symmDiff]
      tauto
    rw [h]
    exact span_difference _ (span_contains (A.cut_of_generator y.mem b)) _ ih

/-- Erase the tags and every ordinary entry at or past the selected bound. -/
def clip (b : I) (x : A.Space) : A.Space :=
  ⟨x.val ∩ mask D b, span_mono (A.starts_subset b) (A.cut_mem x b)⟩

theorem clip_mem (b : I) (x : A.Space) : A.clip b x ∈ A.level b := A.cut_mem x b

theorem twice {a b : I} (hab : a ≤ b) (x : A.Space) :
    A.clip a (A.clip b x) = A.clip a x := by
  apply Row.ext
  have hm : mask D a ⊆ mask D b := image_mono (Iio_subset_Iio hab)
  change x.val ∩ mask D b ∩ mask D a = x.val ∩ mask D a
  rw [inter_assoc, inter_eq_self_of_subset_right hm]

theorem clip_agree {a : I} {x y : A.Space} {K : Set (I ⊕ D)}
    (h : Agree x.val y.val K) : Agree (A.clip a x).val (A.clip a y).val K :=
  fun i hi ↦ and_congr (h i hi) Iff.rfl

end Data

end TopologyByExample.TaggedRows
