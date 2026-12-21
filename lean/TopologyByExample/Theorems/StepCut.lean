/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StepPieces
public import Mathlib.Topology.Homotopy.Contractible

/-!
# Truncating step functions

Replace the values from time `t` onwards by the identity. Moving the cutoff costs
at most the length of the interval swept out. The resulting homotopy contracts the
whole group and restricts to a contraction of each open ball about the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

noncomputable section

namespace TopologyByExample.StepOrbits

open OpenProblems.Solutions.TbeOp3572 OpenProblems.Solutions.TbeOp3572.StepGroup Set MeasureTheory

variable {G : Type} [Group G]

/-- The step function obtained by forgetting the values at and after time `t`. -/
@[expose] def cut (t : unitInterval) (f : Total G) : Total G := by
  let g : Step G := ⟨fun x ↦ if x < (t : ℝ) then f.val x else 1, by
    refine ⟨fun x hx ↦ ?_, fun x ↦ ?_⟩
    · simp [f.val.prop.1 x hx]
    obtain ⟨ε, hε, he⟩ := f.val.prop.2 x
    by_cases hx : x < (t : ℝ)
    · refine ⟨min ε ((t : ℝ) - x), lt_min hε (sub_pos.mpr hx), fun y hy ↦ ?_⟩
      have hyt : y < (t : ℝ) := by linarith [hy.2, min_le_right ε ((t : ℝ) - x)]
      have hye : y ∈ Ico x (x + ε) := ⟨hy.1, hy.2.trans_le (by simp)⟩
      simp only [hyt, hx, ↓reduceIte, he y hye]
    · refine ⟨1, zero_lt_one, fun y hy ↦ ?_⟩
      have hyt := not_lt.mpr ((not_lt.mp hx).trans hy.1)
      simp only [hyt, hx, ↓reduceIte]⟩
  refine ⟨g, ?_⟩
  obtain ⟨T, hT, hc⟩ := f.property
  by_cases ht : 0 < (t : ℝ)
  · refine ⟨insert (t : ℝ) T, fun u hu ↦ ?_, fun x y hx hy hxy ↦ ?_⟩
    · rcases Finset.mem_insert.mp hu with rfl | hm
      · exact ⟨ht, t.property.2⟩
      · exact hT u hm
    change (if x < (t : ℝ) then f.val x else 1) = (if y < (t : ℝ) then f.val y else 1)
    simp only [hxy _ (Finset.mem_insert_self _ _), hc x y hx hy
      (fun u hu ↦ hxy u (Finset.mem_insert_of_mem hu))]
  · refine ⟨T, hT, fun x y hx hy _ ↦ ?_⟩
    change (if x < (t : ℝ) then f.val x else 1) = (if y < (t : ℝ) then f.val y else 1)
    rw [ite_eq_right (not_lt.mpr ((not_lt.mp ht).trans hx)),
      ite_eq_right (not_lt.mpr ((not_lt.mp ht).trans hy))]

/-- Evaluation before the cutoff is unchanged. -/
theorem cut_apply (t : unitInterval) (f : Total G) (x : ℝ) :
    (cut t f).val x = if x < (t : ℝ) then f.val x else 1 := rfl

/-- Truncation can only decrease disagreement. -/
theorem dist_cut_le (t : unitInterval) (f g : Total G) :
    dist (cut t f) (cut t g) ≤ dist f g := by
  apply ENNReal.toReal_mono (volume_disagree_ne_top f.val g.val)
  apply measure_mono
  rintro x ⟨hne, hx⟩
  refine ⟨fun he ↦ hne ?_, hx⟩
  rw [cut_apply, cut_apply, he]

private theorem dist_cut_time_le (s t : unitInterval) (f : Total G) :
    dist (cut s f) (cut t f) ≤ dist s t := by
  have hsub : disagree (cut s f).val (cut t f).val ⊆
      Ico (min (s : ℝ) (t : ℝ)) (max (s : ℝ) (t : ℝ)) := by
    rintro x ⟨hne, hx⟩
    apply mem_Ico_of_ite_ne (a := f.val x)
    simpa only [mem_ofPred_eq, hx.1, true_and, cut_apply] using hne
  change (volume (disagree (cut s f).val (cut t f).val)).toReal ≤ dist (s : ℝ) (t : ℝ)
  refine (ENNReal.toReal_mono (by simp [Real.volume_Ico]) (measure_mono hsub)).trans ?_
  rw [Real.volume_Ico, ENNReal.toReal_ofReal (sub_nonneg.2 min_le_max),
    max_sub_min_eq_abs', Real.dist_eq]

/-- Truncation varies continuously in the time and the function. -/
theorem continuous_cut : Continuous (fun p : unitInterval × Total G ↦ cut p.1 p.2) := by
  refine (LipschitzWith.of_dist_le_mul (K := 2) fun p q ↦ ?_).continuous
  refine (dist_triangle _ (cut q.1 p.2) _).trans ?_
  refine (add_le_add (dist_cut_time_le p.1 q.1 p.2) (dist_cut_le q.1 p.2 q.2)).trans ?_
  rw [Prod.dist_eq, NNReal.coe_ofNat, two_mul]
  exact add_le_add (le_max_left _ _) (le_max_right _ _)

/-- Functions supported before a fixed time form a closed subspace. -/
theorem isClosed_tail (r : ℝ) (hr : r ∈ Icc (0 : ℝ) 1) :
    IsClosed {f : Total G | ∀ s : ℝ, r ≤ s → f.val s = 1} := by
  let t : unitInterval := ⟨r, hr⟩
  have he : {f : Total G | ∀ s : ℝ, r ≤ s → f.val s = 1} = {f | cut t f = f} := by
    ext f
    constructor
    · intro h
      refine Subtype.ext (StepGroup.ext fun x ↦ ?_)
      rw [cut_apply]
      split
      · rfl
      · exact (h x (not_lt.mp ‹_›)).symm
    · intro h s hs
      change cut t f = f at h
      rw [← h, cut_apply, ite_eq_right (not_lt.mpr hs)]
  rw [he]
  exact isClosed_eq (continuous_cut.comp (continuous_const.prodMk continuous_id)) continuous_id

private theorem cut_zero (f : Total G) : cut 0 f = 1 := by
  refine Subtype.ext (StepGroup.ext fun x ↦ ?_)
  rw [cut_apply]
  split
  · exact f.val.prop.1 x (fun h ↦ (not_lt.mpr h.1) ‹_›)
  · rfl

private theorem cut_one (f : Total G) : cut 1 f = f := by
  refine Subtype.ext (StepGroup.ext fun x ↦ ?_)
  rw [cut_apply]
  split
  · rfl
  · rename_i hx
    exact (f.val.prop.1 x (fun h ↦ hx h.2)).symm

/-- Moving the cutoff from zero to one contracts the group. -/
theorem contractible : ContractibleSpace (Total G) := by
  refine (contractible_iff_id_nullhomotopic _).2 ⟨1, .symm ⟨?_⟩⟩
  exact ⟨⟨_, continuous_cut⟩, cut_zero, cut_one⟩

/-- The same contraction works inside any ball about the identity. -/
theorem ball_contractible (r : ℝ) (hr : 0 < r) :
    ContractibleSpace (Metric.ball (1 : Total G) r) := by
  let B := Metric.ball (1 : Total G) r
  have hm (t : unitInterval) (f : B) : cut t f.val ∈ B := by
    have he : cut t (1 : Total G) = 1 := by
      refine Subtype.ext (StepGroup.ext fun x ↦ ?_)
      rw [cut_apply]
      split <;> rfl
    have hl := dist_cut_le t f.val 1
    rw [he] at hl
    exact hl.trans_lt f.property
  refine (contractible_iff_id_nullhomotopic _).2
    ⟨⟨1, Metric.mem_ball_self hr⟩, .symm ⟨?_⟩⟩
  exact ⟨⟨fun p ↦ ⟨_, hm p.1 p.2⟩, (continuous_cut.comp
    (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _⟩,
    fun f ↦ Subtype.ext (cut_zero f.val), fun f ↦ Subtype.ext (cut_one f.val)⟩

end TopologyByExample.StepOrbits
