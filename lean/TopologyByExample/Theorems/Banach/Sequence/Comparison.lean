/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Mass

/-!
# Recovering the coordinates from the truncated sums

Let `a` and `b` be two summable families of nonnegative reals. Write
`A i = ∑' j, min (a i) (a j)`, and define `B` in the same way.
If `a i > b i` then either the difference `A i - B i` already dominates
`a i - b i` term by term, or there is a negative contribution. Among
negative contributions choose a `k` for which `b k` is maximal. Subtracting
the difference at this one index compensates for every negative contribution
at once. This controls each original coordinate by twice the supremum norm
of the difference of the transformed families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped lp

namespace TopologyByExample.Banach

variable {ι V : Type*} [NormedAddCommGroup V]

private theorem contribution_le {a b c d s t : ℝ} (hab : b ≤ a) (hk : c < min b d)
    (h : t ≤ d ∨ min b t ≤ s) : min b t - min d t ≤ min a s - min c s := by
  obtain ⟨hc, hd⟩ := lt_min_iff.mp hk
  rcases le_or_gt t d with ht | ht
  · rw [min_eq_right ht]
    exact (sub_nonpos.mpr (min_le_right _ _)).trans
      (sub_nonneg.mpr (min_le_min_right _ (hc.le.trans hab)))
  · have hs := h.resolve_left (not_le.mpr ht)
    exact sub_le_sub (le_min ((min_le_left _ _).trans hab) hs)
      (le_min ((min_le_left _ _).trans hd.le) ((min_le_left _ _).trans (hd.le.trans ht.le)))

private theorem le_hasSum_nonneg {f : ι → ℝ} {s : ℝ} (h : HasSum f s)
    (hn : ∀ j, 0 ≤ f j) (i : ι) : f i ≤ s :=
  (h.summable.le_tsum i (fun j _ ↦ hn j)).trans_eq h.tsum_eq

private theorem norm_apply_sub_le (x y : ℓ¹(ι, V)) {δ : ℝ} (hδ : 0 ≤ δ)
    (h : ∀ j, |levelMass x j - levelMass y j| ≤ δ) (i : ι) : ‖x i‖ - ‖y i‖ ≤ 2 * δ := by
  rcases le_total ‖x i‖ ‖y i‖ with hxy | hxy
  · exact (sub_nonpos.mpr hxy).trans (mul_nonneg (by norm_num) hδ)
  let s := {j | ‖x j‖ < min ‖y i‖ ‖y j‖}
  have hsum := (hasSum_levelMass x i).sub (hasSum_levelMass y i)
  by_cases hs : s.Nonempty
  · obtain ⟨k, hk, hm⟩ := exists_max_norm_on y (s := s) (by
      obtain ⟨j, hj⟩ := hs
      exact ⟨j, hj, (norm_nonneg _).trans_lt (lt_min_iff.mp hj).2⟩)
    have hn (j : ι) : 0 ≤
        (min ‖x i‖ ‖x j‖ - min ‖x k‖ ‖x j‖) -
        (min ‖y i‖ ‖y j‖ - min ‖y k‖ ‖y j‖) := by
      apply sub_nonneg.mpr
      apply contribution_le hxy hk
      exact or_iff_not_imp_right.mpr fun he ↦ hm j (lt_of_not_ge he)
    have hle := le_hasSum_nonneg (((hasSum_levelMass x i).sub (hasSum_levelMass x k)).sub
      ((hasSum_levelMass y i).sub (hasSum_levelMass y k))) hn i
    rw [min_self, min_self, min_eq_left ((lt_min_iff.mp hk).1.le.trans hxy)] at hle
    have hc : ‖x k‖ ≤ min ‖y k‖ ‖y i‖ := by rw [min_comm]; exact le_of_lt hk
    linarith only [hle, hc, (abs_le.mp (h i)).2, (abs_le.mp (h k)).1]
  · have hn (j : ι) : 0 ≤ min ‖x i‖ ‖x j‖ - min ‖y i‖ ‖y j‖ :=
      sub_nonneg.mpr (le_min ((min_le_left _ _).trans hxy) (le_of_not_gt fun hj ↦ hs ⟨j, hj⟩))
    have hle := le_hasSum_nonneg hsum hn i
    rw [min_self, min_self] at hle
    linarith only [hle, (abs_le.mp (h i)).2, hδ]

/-- Each original coordinate norm varies by at most twice the uniform variation
of the transformed coordinates. -/
theorem abs_norm_apply_sub_le (x y : ℓ¹(ι, V)) {δ : ℝ} (hδ : 0 ≤ δ)
    (h : ∀ j, |levelMass x j - levelMass y j| ≤ δ) (i : ι) :
    |‖x i‖ - ‖y i‖| ≤ 2 * δ :=
  abs_sub_le_iff.mpr ⟨norm_apply_sub_le x y hδ h i,
    norm_apply_sub_le y x hδ (fun j ↦ (abs_sub_comm _ _).trans_le (h j)) i⟩

/-- Away from a finite set, a uniform bound on the level masses bounds the
entire remaining sum of coordinate norms. -/
theorem norm_one_le_sum_add (x : ℓ¹(ι, V)) (s : Finset ι) {δ : ℝ} (hδ : 0 ≤ δ)
    (h : ∀ i ∉ s, levelMass x i ≤ δ) : ‖x‖ ≤ ∑ i ∈ s, ‖x i‖ + δ := by
  classical
  by_cases hs : ∃ i ∉ s, 0 < ‖x i‖
  · obtain ⟨k, hk, hmax⟩ := exists_max_norm_on x (s := (↑s : Set ι)ᶜ) hs
    let g (i : ι) : ℝ := if i ∈ s then ‖x i‖ else 0
    have hg : HasSum g (∑ i ∈ s, ‖x i‖) := by
      rw [show ∑ i ∈ s, ‖x i‖ = ∑ i ∈ s, g i from
        Finset.sum_congr rfl fun i hi ↦ (ite_eq_left hi).symm]
      exact hasSum_sum_of_ne_finset_zero fun i hi ↦ ite_eq_right hi
    refine le_trans ?_ (add_le_add le_rfl (h k hk))
    apply hasSum_le _ (hasSum_norm_one x) (hg.add (hasSum_levelMass x k))
    intro i
    change ‖x i‖ ≤ g i + min ‖x k‖ ‖x i‖
    unfold g
    split
    · exact le_add_of_nonneg_right (le_min (norm_nonneg _) (norm_nonneg _))
    · next hi => rw [min_eq_right (hmax i hi), zero_add]
  · have hzero (i) (hi : i ∉ s) : ‖x i‖ = 0 :=
      le_antisymm (le_of_not_gt fun hp ↦ hs ⟨i, hi, hp⟩) (norm_nonneg _)
    rw [(hasSum_norm_one x).unique (hasSum_sum_of_ne_finset_zero hzero)]
    exact le_add_of_nonneg_right hδ

end TopologyByExample.Banach
