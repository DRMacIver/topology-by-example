/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Path
import Mathlib.Data.Nat.Find

/-!
# Interpolating between concentric annuli

For radii `b (r + 1) < a r < b r`, prescribe the value `v r` throughout the closed
annulus of radii `[a r, b r]`. A path from each value to the previous one fills
the intervening gap. The resulting function of the radius is continuous wherever
some inner radius is strictly smaller. In particular, if the radii decrease to
zero, it is continuous at every positive radius.

The original interval arguments were written by Gemini (Google's AI model) and
Codex (OpenAI's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {v : ℕ → X}

/-- The path for a gap runs from the smaller annulus to the larger one. -/
abbrev AnnulusPaths (v : ℕ → X) := ∀ r, Path (v (r + 1)) (v r)

open Classical in
/-- Use a prescribed path on each gap, extending it constantly over the adjacent annuli. -/
def annulusMap (a b : ℕ → ℝ) (p : AnnulusPaths v) (t : ℝ) : X :=
  if h : ∃ r : ℕ, b (r + 1) < t then
    let r := Nat.find h
    (p r).extend ((t - b (r + 1)) / (a r - b (r + 1)))
  else v 0

variable {a b : ℕ → ℝ} {p : AnnulusPaths v} {r : ℕ} {t : ℝ}

private theorem annulusMap_eq_extend (hab : ∀ i, a i < b i) (hba : ∀ i, b (i + 1) < a i)
    (hlo : b (r + 1) < t) (hhi : t ≤ b r ∨ r = 0) :
    annulusMap a b p t = (p r).extend ((t - b (r + 1)) / (a r - b (r + 1))) := by
  have hb : StrictAnti b := strictAnti_nat_of_succ_lt fun i ↦ (hba i).trans (hab i)
  have h : ∃ i : ℕ, b (i + 1) < t := ⟨r, hlo⟩
  have hr : Nat.find h = r := by
    refine (Nat.find_eq_iff h).mpr ⟨hlo, fun i hi ↦ ?_⟩
    exact not_lt.mpr ((hhi.resolve_right (Nat.ne_zero_of_lt hi)).trans (hb.antitone hi))
  unfold annulusMap
  rw [dite_eq_left h, hr]

private theorem annulusMap_eq_value (hab : ∀ i, a i < b i) (hba : ∀ i, b (i + 1) < a i)
    (hlo : a r ≤ t) (hhi : t ≤ b r ∨ r = 0) : annulusMap a b p t = v r := by
  rw [annulusMap_eq_extend hab hba ((hba r).trans_le hlo) hhi]
  exact (p r).extend_of_one_le
    ((one_le_div (sub_pos.mpr (hba r))).mpr (sub_le_sub hlo le_rfl))

/-- The prescribed value is attained on the entire closed annulus. -/
theorem annulusMap_eq_of_mem_Icc (hab : ∀ i, a i < b i) (hba : ∀ i, b (i + 1) < a i)
    (hlo : a r ≤ t) (hhi : t ≤ b r) : annulusMap a b p t = v r :=
  annulusMap_eq_value hab hba hlo (.inl hhi)

/-- Only a single annulus strictly inside the given radius is needed for continuity. -/
theorem continuousAt_annulusMap (hab : ∀ i, a i < b i) (hba : ∀ i, b (i + 1) < a i)
    (ht : ∃ r, a r < t) : ContinuousAt (annulusMap a b p) t := by
  have hlt := Nat.find_spec ht
  cases hr : Nat.find ht with
  | zero =>
    rw [hr] at hlt
    refine (continuousAt_const (y := v 0)).congr ?_
    filter_upwards [isOpen_Ioi.mem_nhds hlt] with s hs
    exact (annulusMap_eq_value hab hba (le_of_lt hs) (.inr rfl)).symm
  | succ r =>
    rw [hr] at hlt
    have hle : t ≤ a r := not_lt.mp (Nat.find_min ht (hr ▸ Nat.lt_succ_self r))
    have hc : Continuous fun s : ℝ ↦ (p r).extend ((s - b (r + 1)) / (a r - b (r + 1))) :=
      (p r).continuous_extend.comp ((continuous_id.sub continuous_const).div_const _)
    refine hc.continuousAt.congr ?_
    filter_upwards [isOpen_Ioo.mem_nhds ⟨hlt, hle.trans_lt (hab r)⟩] with s hs
    by_cases h : s ≤ b (r + 1)
    · rw [annulusMap_eq_of_mem_Icc hab hba (le_of_lt hs.1) h]
      exact (p r).extend_of_le_zero
        (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr h) (sub_nonneg.mpr (hba r).le))
    · exact (annulusMap_eq_extend hab hba (lt_of_not_ge h) (.inl hs.2.le)).symm

/-- Linear paths between successive values in a closed interval. -/
def intervalSteps {x y : ℝ} (v : ℕ → Icc x y) : AnnulusPaths v := fun r ↦ {
  toFun := Icc.convexComb (v (r + 1)) (v r)
  continuous_toFun := Icc.continuous_convexComb _ _
  source' := Icc.convexComb_zero _ _
  target' := Icc.convexComb_one _ _ }

end TopologyByExample
