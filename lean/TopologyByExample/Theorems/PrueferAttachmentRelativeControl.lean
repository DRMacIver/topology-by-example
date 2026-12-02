/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferAttachmentRelative

/-!
# Support and boundary control for the relative slit map

Away from a zero of the coefficient, the relative map is uniformly the identity
at sufficiently large heights. At the new slit, its inverse escapes to vertical
infinity. Quantitative height estimates give compact-head convergence once the
coefficient is sufficiently small on the chosen fibre envelopes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

@[simp] theorem relativeHomeomorph_apply (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) (p : ℝ × ℝ) :
    (relativeHomeomorph c hcont hc p : ℝ × ℝ) = relativeMap c p := rfl

/-- The relative inverse preserves the horizontal coordinate exactly. -/
@[simp] theorem relativeHomeomorph_symm_fst (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) (p : RelativeTarget c) :
    ((relativeHomeomorph c hcont hc).symm p).1 = p.val.1 := by
  have h := congrArg (fun q : RelativeTarget c ↦ q.val.1)
    ((relativeHomeomorph c hcont hc).apply_symm_apply p)
  exact h

/-- The inverse height solves the explicit triangular equation. -/
theorem relativeHomeomorph_symm_height (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) (p : RelativeTarget c) :
    relativeHeight (c p.val.1) ((relativeHomeomorph c hcont hc).symm p).2 = p.val.2 := by
  have h := congrArg (fun q : RelativeTarget c ↦ q.val.2)
    ((relativeHomeomorph c hcont hc).apply_symm_apply p)
  change relativeHeight (c ((relativeHomeomorph c hcont hc).symm p).1)
    ((relativeHomeomorph c hcont hc).symm p).2 = p.val.2 at h
  simpa only [relativeHomeomorph_symm_fst] using h

/-- A moved point has positive height and lies below the coefficient-dependent cutoff. -/
theorem relativeHeight_ne_self {a y : ℝ} (h : relativeHeight a y ≠ y) :
    0 < y ∧ a * y < 1 := by
  have hy : 0 < y := by
    by_contra hy
    exact h (relativeHeight_of_nonpos a (le_of_not_gt hy))
  refine ⟨hy, ?_⟩
  by_contra hay
  exact h (relativeHeight_of_large hy.le (le_of_not_gt hay))

/-- Near a positive-coefficient longitude, a uniform upper strip is fixed pointwise. -/
theorem exists_fixed_upper_strip (c : ℝ → ℝ) (hcont : Continuous c)
    {x : ℝ} (hx : 0 < c x) :
    ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ ∃ R : ℝ, 0 < R ∧
      ∀ u ∈ U, ∀ y, R ≤ y → relativeMap c (u, y) = (u, y) := by
  let d := c x / 2
  have hd : 0 < d := half_pos hx
  let U := {u | d < c u}
  refine ⟨U, isOpen_lt continuous_const hcont, half_lt_self hx, 1 / d,
    one_div_pos.mpr hd, ?_⟩
  intro u hu y hy
  change (u, relativeHeight (c u) y) = (u, y)
  apply congrArg (Prod.mk u)
  apply relativeHeight_of_large ((one_div_pos.mpr hd).le.trans hy)
  have hmul := mul_le_mul_of_nonneg_left hy hd.le
  have hdy : 1 ≤ d * y := by simpa [hd.ne'] using hmul
  exact hdy.trans (mul_le_mul_of_nonneg_right (le_of_lt (show d < c u from hu))
    ((one_div_pos.mpr hd).le.trans hy))

/-- A nonnegative height is compressed by at most its vanishing coefficient error. -/
theorem relativeHeight_bounds {a y : ℝ} (ha : 0 ≤ a) (hy : 0 ≤ y) :
    y / (1 + y) ≤ relativeHeight a y ∧
      relativeHeight a y ≤ y / (1 + y) + a * y ^ 2 := by
  have hfrac : y / (1 + y) ≤ y := by
    rw [div_le_iff₀ (by linarith : 0 < 1 + y)]
    nlinarith [sq_nonneg y]
  simp only [relativeHeight, relativeCore, max_eq_left hy]
  exact ⟨le_min hfrac (le_add_of_nonneg_right (mul_nonneg ha (sq_nonneg y))),
    min_le_right _ _⟩

/-- Quantitative convergence to the new origin's height. -/
theorem relativeHeight_error {a y : ℝ} (ha : 0 ≤ a) (hy : 0 ≤ y) :
    |relativeHeight a y - 1| ≤ 1 / (1 + y) + a * y ^ 2 := by
  obtain ⟨hlower, hupper⟩ := relativeHeight_bounds ha hy
  have hden : 0 < 1 + y := by linarith
  have hsum : y / (1 + y) + 1 / (1 + y) = 1 := by field_simp; ring
  have hinv : 0 ≤ 1 / (1 + y) := (one_div_pos.mpr hden).le
  have herr : 0 ≤ a * y ^ 2 := mul_nonneg ha (sq_nonneg y)
  rw [abs_le]
  constructor <;> linarith

/-- Flat coefficients send heights escaping to infinity to the new origin's height. -/
theorem tendsto_relativeHeight_of_flat {ι : Type*} {l : Filter ι} {a y : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hy : Tendsto y l atTop)
    (hflat : Tendsto (fun i ↦ a i * (max (y i) 0) ^ 2) l (𝓝 0)) :
    Tendsto (fun i ↦ relativeHeight (a i) (y i)) l (𝓝 1) := by
  have hy' : Tendsto (fun i ↦ 1 + y i) l atTop :=
    tendsto_atTop_mono (fun i ↦ by linarith) hy
  have hinv : Tendsto (fun i ↦ 1 / (1 + y i)) l (𝓝 0) := by
    simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp hy'
  have hsum : Tendsto (fun i ↦ 1 / (1 + y i) + a i * (max (y i) 0) ^ 2) l (𝓝 0) := by
    simpa only [zero_add] using hinv.add hflat
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [hy.eventually (eventually_ge_atTop 0), hsum.eventually (gt_mem_nhds hε)]
    with i hyi hsum_i
  rw [Real.dist_eq]
  apply (relativeHeight_error (ha i) hyi).trans_lt
  simpa only [max_eq_left hyi] using hsum_i

/-- The central incoming line approaches the new origin. -/
theorem tendsto_relativeHeight_central : Tendsto (relativeHeight 0) atTop (𝓝 1) :=
  tendsto_relativeHeight_of_flat (fun _ ↦ le_rfl) tendsto_id
    (by simpa only [zero_mul] using (tendsto_const_nhds : Tendsto (fun _ : ℝ ↦ (0 : ℝ))
      atTop (𝓝 0)))

/-- Uniform horizontal, height and coefficient bounds give uniform convergence of whole
compact head images, not merely convergence of one chosen point on each head. -/
theorem relativeMap_eventually_subset (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (B : ℕ → Set (ℝ × ℝ))
    (hx : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, |p.1| < ε)
    (hy : ∀ R : ℝ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, R ≤ p.2)
    (hflat : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 < ε)
    {U : Set (ℝ × ℝ)} (hU : U ∈ 𝓝 ((0, 1) : ℝ × ℝ)) :
    ∀ᶠ n : ℕ in atTop, relativeMap c '' B n ⊆ U := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have hinv : Tendsto (fun y : ℝ ↦ 1 / (1 + y)) atTop (𝓝 0) := by
    have hy' : Tendsto (fun y : ℝ ↦ 1 + y) atTop atTop :=
      tendsto_atTop_mono (fun y ↦ by dsimp; linarith) tendsto_id
    simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp hy'
  obtain ⟨R, hR⟩ := eventually_atTop.mp (hinv.eventually (gt_mem_nhds (half_pos hε)))
  filter_upwards [hx ε hε, hy (max R 0), hflat (ε / 2) (half_pos hε)]
    with n hnx hny hnf
  rintro _ ⟨p, hp, rfl⟩
  apply hball
  have hp0 : 0 ≤ p.2 := (le_max_right R 0).trans (hny p hp)
  have hpR : R ≤ p.2 := (le_max_left R 0).trans (hny p hp)
  have hcorr : c p.1 * p.2 ^ 2 < ε / 2 := by
    simpa only [max_eq_left hp0] using hnf p hp
  have hheight : |relativeHeight (c p.1) p.2 - 1| < ε :=
    (relativeHeight_error (hc p.1) hp0).trans_lt (by linarith [hR p.2 hpR])
  simpa only [Metric.mem_ball, relativeMap, Prod.dist_eq, Real.dist_eq, sub_zero,
    max_lt_iff] using And.intro (hnx p hp) hheight

/-- Approaching a point of the omitted slit forces inverse heights to infinity. -/
theorem tendsto_inverse_height {ι : Type*} {l : Filter ι} (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) {x v : ℝ} (hx : c x = 0)
    (hv : 1 ≤ v) {q : ι → RelativeTarget c}
    (hq : Tendsto (fun i ↦ (q i : ℝ × ℝ)) l (𝓝 (x, v))) :
    Tendsto (fun i ↦ ((relativeHomeomorph c hcont hc).symm (q i)).2) l atTop := by
  apply tendsto_atTop.2
  intro R
  have hlim : Tendsto (fun i ↦ relativeHeight (c (q i).val.1) R) l
      (𝓝 (relativeHeight 0 R)) := by
    have := continuous_relativeHeight.continuousAt.tendsto.comp
      ((hcont.continuousAt.tendsto.comp (hq.fst_nhds)).prodMk_nhds (tendsto_const_nhds (x := R)))
    simpa only [hx, Function.comp_def] using this
  have hlt : relativeHeight 0 R < v := (relativeHeight_zero_lt_one R).trans_le hv
  filter_upwards [hlim.eventually_lt (hq.snd_nhds) hlt] with i hi
  have heq := relativeHomeomorph_symm_height c hcont hc (q i)
  rw [← heq] at hi
  exact ((strictMono_relativeHeight (hc (q i).val.1)).lt_iff_lt.mp hi).le

end TopologyByExample.PrueferAttachment
