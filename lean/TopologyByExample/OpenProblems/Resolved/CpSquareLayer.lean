/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpSquareBase
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# One level of the search for a spatial scale

A reading with absolute value at most two gets the full weight of its cell.
One of absolute value at least three gets zero weight. Normalize by the larger
of one and the sum of the weights. The unused weight goes to the result of
the finer search. A fully weighted cell thus cuts off all finer levels.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpSquare.Grid

variable {X : Type} [MetricSpace X] {F : Set X} {I : ℕ → Type} (d : Grid X F I)

public theorem continuous_diff (n k : ℕ) (i : I k) : Continuous (d.diff n k i) := by
  have ce (x : X) : Continuous (fun g : CpSpace X ↦ g.val x) :=
    (continuous_apply x).comp
      (continuous_subtypeVal : Continuous (Subtype.val : CpSpace X → X → ℝ))
  exact ((ce _).sub (ce _)).div_const _

private def wt (n k : ℕ) (i : I k) (a : CpSpace X × F) : ℝ :=
  d.ρ k i a.2.val * max 0 (min 1 (3 - |d.diff n k i a.1|))

private theorem wt_nonneg (n k : ℕ) (i : I k) (a : CpSpace X × F) :
    0 ≤ d.wt n k i a :=
  mul_nonneg (d.nonneg _ _ _) (le_max_left _ _)

private theorem wt_mem (n k : ℕ) (i : I k) (a : CpSpace X × F)
    (h : d.wt n k i a ≠ 0) : a.2.val ∈ d.B k i :=
  d.support k i (left_ne_zero_of_mul h)

private theorem continuous_wt (n k : ℕ) (i : I k) :
    Continuous (d.wt n k i) :=
  ((d.ρ k i).continuous.comp (continuous_subtypeVal.comp continuous_snd)).mul
    (continuous_const.max (continuous_const.min (continuous_const.sub
      (((d.continuous_diff n k i).comp continuous_fst).abs))))

private theorem wt_lf (n k : ℕ) :
    LocallyFinite (fun i ↦ Function.support (d.wt n k i)) :=
  ((d.lf k).preimage_continuous
    (show Continuous (fun a : CpSpace X × F ↦ a.2.val) from
      continuous_subtypeVal.comp continuous_snd)).subset fun i a h ↦ d.wt_mem n k i a h

private def mass (n k : ℕ) (a : CpSpace X × F) : ℝ := ∑ᶠ i, d.wt n k i a

private def mix (L : ℝ → E) (n k : ℕ) (a : CpSpace X × F) : E :=
  ∑ᶠ i, d.wt n k i a • (scale n k • L (d.diff n k i a.1))

/-- The first available weight goes to this level. The rest goes to `y`. -/
public def layer (L : ℝ → E) (n k : ℕ) (a : CpSpace X × F) (y : E) : E :=
  let t := (max 1 (d.mass n k a))⁻¹
  (1 - t * d.mass n k a) • y + t • d.mix L n k a

public theorem continuous_layer (L : ℝ → E) (hL : Continuous L) (n k : ℕ) :
    Continuous (fun p : (CpSpace X × F) × E ↦ d.layer L n k p.1 p.2) := by
  have hm : Continuous (d.mass n k) :=
    continuous_finsum (d.continuous_wt n k) (d.wt_lf n k)
  have ht : Continuous (fun a ↦ (max 1 (d.mass n k a))⁻¹) :=
    (continuous_const.max hm).inv₀ fun _ ↦ (lt_of_lt_of_le zero_lt_one (le_max_left _ _)).ne'
  have hv : Continuous (d.mix L n k) := by
    refine continuous_finsum (fun i ↦ (d.continuous_wt n k i).smul
      ((continuous_const (y := scale n k)).smul (hL.comp
        ((d.continuous_diff n k i).comp continuous_fst)))) ?_
    refine (d.wt_lf n k).subset fun i a ha hw ↦ ha ?_
    change d.wt n k i a • (scale n k • L (d.diff n k i a.1)) = 0
    rw [hw, zero_smul]
  exact ((continuous_const.sub ((ht.mul hm).comp continuous_fst)).smul continuous_snd).add
    ((ht.comp continuous_fst).smul (hv.comp continuous_fst))

/-- A full reading makes the result independent of the finer levels. -/
public theorem layer_stop (L : ℝ → E) (n k : ℕ) (a : CpSpace X × F)
    (h : ∃ i, d.ρ k i a.2.val = 1 ∧ |d.diff n k i a.1| ≤ 2) (y z : E) :
    d.layer L n k a y = d.layer L n k a z := by
  obtain ⟨i, hi, ht⟩ := h
  have hw : d.wt n k i a = 1 := by
    rw [wt, hi, min_eq_left (by linarith), max_eq_right zero_le_one, one_mul]
  have hs : 1 ≤ d.mass n k a := by
    let s := (d.wt_lf n k).point_finite a
    rw [mass, finsum_eq_sum_of_support_subset _ (s := s.toFinset)
      (fun j hj ↦ s.mem_toFinset.mpr hj)]
    have hi' : i ∈ s.toFinset := s.mem_toFinset.mpr (show d.wt n k i a ≠ 0 by
      rw [hw]; exact one_ne_zero)
    exact hw.symm.le.trans (Finset.single_le_sum (f := fun j ↦ d.wt n k j a)
      (fun j _ ↦ d.wt_nonneg n k j a) hi')
  simp only [layer, max_eq_right hs, inv_mul_cancel₀ (zero_lt_one.trans_le hs).ne',
    sub_self, zero_smul]

private theorem average_ball {J : Type} (s : Finset J) (w : J → ℝ) (v : J → E)
    (y z : E) (ε : ℝ) (hw : ∀ i, 0 ≤ w i) (hy : ‖z - y‖ ≤ ε)
    (hv : ∀ i, w i ≠ 0 → ‖z - v i‖ ≤ ε) :
    let m := ∑ i ∈ s, w i
    let t := (max 1 m)⁻¹
    ‖z - ((1 - t * m) • y + t • ∑ i ∈ s, w i • v i)‖ ≤ ε := by
  intro m t
  have hp : 0 < max 1 m := zero_lt_one.trans_le (le_max_left _ _)
  have ht : 0 ≤ t := (inv_pos.mpr hp).le
  have ha : 0 ≤ 1 - t * m := sub_nonneg.mpr (by
    rw [show t = (max 1 m)⁻¹ from rfl, inv_mul_eq_div]
    exact (div_le_one hp).mpr (le_max_right _ _))
  have hs : ‖∑ i ∈ s, (w i • z - w i • v i)‖ ≤ m * ε := by
    unfold m
    rw [Finset.sum_mul]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ ↦ ?_)
    by_cases hi : w i = 0
    · simp only [hi, zero_smul, sub_self, norm_zero, zero_mul, le_refl]
    rw [← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_nonneg (hw i)]
    exact mul_le_mul_of_nonneg_left (hv i hi) (hw i)
  have hz : (1 - t * m) • z + t • (∑ i ∈ s, w i • z) = z := by
    rw [← Finset.sum_smul, smul_smul, ← add_smul]
    change (1 - t * m + t * m) • z = z
    rw [sub_add_cancel, one_smul]
  conv_lhs => arg 1; lhs; rw [← hz]
  rw [add_sub_add_comm, ← smul_sub, ← smul_sub, ← Finset.sum_sub_distrib]
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs,
    abs_of_nonneg ha, abs_of_nonneg ht]
  refine (add_le_add (mul_le_mul_of_nonneg_left hy ha)
    (mul_le_mul_of_nonneg_left hs ht)).trans ?_
  rw [sub_mul, one_mul, mul_assoc, sub_add_cancel]

/-- A level preserves an error bound if every contributing cell does. -/
public theorem layer_ball (L : ℝ → E) (n k : ℕ) (a : CpSpace X × F) (z y : E) (ε : ℝ)
    (hy : ‖z - y‖ ≤ ε)
    (h : ∀ i, a.2.val ∈ d.B k i → |d.diff n k i a.1| < 3 →
      ‖z - scale n k • L (d.diff n k i a.1)‖ ≤ ε) :
    ‖z - d.layer L n k a y‖ ≤ ε := by
  let s := (d.wt_lf n k).point_finite a
  let w (i : I k) := d.wt n k i a
  let v (i : I k) := scale n k • L (d.diff n k i a.1)
  have hs : Function.support w ⊆ ↑s.toFinset := fun _ hi ↦ s.mem_toFinset.mpr hi
  have hm : d.mass n k a = ∑ i ∈ s.toFinset, w i := finsum_eq_sum_of_support_subset w hs
  have hv : d.mix L n k a = ∑ i ∈ s.toFinset, w i • v i :=
    finsum_eq_sum_of_support_subset _ ((Function.support_smul_subset_left w v).trans hs)
  unfold layer
  rw [hm, hv]
  refine average_ball _ w v y z ε (fun i ↦ d.wt_nonneg n k i a) hy fun i hwi ↦
    h i (d.wt_mem n k i a hwi) ?_
  by_contra! he
  apply hwi
  unfold w wt
  rw [max_eq_left ((min_le_right _ _).trans (sub_nonpos.mpr he)), mul_zero]

/-- The value at a point only reads cells that contain it. -/
public theorem layer_congr (L : ℝ → E) (n k : ℕ) (g g' : CpSpace X) (x : F)
    (h : ∀ i, x.val ∈ d.B k i → d.diff n k i g = d.diff n k i g') (y : E) :
    d.layer L n k (g, x) y = d.layer L n k (g', x) y := by
  have he (i : I k) : d.wt n k i (g, x) = d.wt n k i (g', x) := by
    by_cases hi : x.val ∈ d.B k i
    · simp only [wt, h i hi]
    have hz : d.ρ k i x.val = 0 := not_ne_iff.mp (fun hu ↦ hi (d.support k i hu))
    simp only [wt, hz, zero_mul]
  have hm : d.mass n k (g, x) = d.mass n k (g', x) := by
    unfold mass
    exact congrArg finsum (funext he)
  have hv : d.mix L n k (g, x) = d.mix L n k (g', x) := by
    unfold mix
    apply congrArg finsum
    funext i
    by_cases hi : x.val ∈ d.B k i
    · simp only [he i, h i hi]
    have hz : d.ρ k i x.val = 0 := not_ne_iff.mp (fun hu ↦ hi (d.support k i hu))
    simp only [wt, hz, zero_mul, zero_smul]
  unfold layer
  rw [hm, hv]

end TopologyByExample.OpenProblems.Resolved.CpSquare.Grid
