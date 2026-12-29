/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Angular
import Mathlib.Tactic.Linarith

/-!
# A homeomorphism supported on a cylinder

Use height to run the angular motion forwards near the lower
end of the cylinder and backwards near its upper end. The motion
does not change the height.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {t : Weight} {r : ℝ}

/-- The time of the angular motion at height r. -/
def phase (t : Weight) (r : ℝ) := min (r / t.val - 1) (3 - 4 * r)

@[fun_prop] theorem continuous_phase (t : Weight) : Continuous (phase t) := by
  unfold phase; fun_prop

theorem phase_out (t : Weight) (hr : r ≤ 0 ∨ 1 ≤ r) : phase t r ≤ -1 := by
  rcases hr with h | h
  · exact (min_le_left _ _).trans (by linarith [div_nonpos_of_nonpos_of_nonneg h t.property.1.le])
  · exact (min_le_right _ _).trans (by linarith)

theorem phase_eq (t : Weight) (hr : r < 1 / 100) (hp : phase t r ≤ 1) :
    phase t r = r / t.val - 1 := by
  apply min_eq_left
  rcases min_le_iff.mp hp with h | h <;> linarith

theorem phase_start (t : Weight) (hr : r < 1 / 100) (hp : phase t r ≤ 0) : r ≤ t.val := by
  rw [phase_eq t hr (hp.trans zero_le_one)] at hp
  exact (div_le_one t.property.1).mp (sub_nonpos.mp hp)

theorem level_eq (t : Weight) (hr : r < 1 / 100) (hp : phase t r ≤ 1) :
    r = t.val * (1 + phase t r) := by
  rw [phase_eq t hr hp, add_sub_cancel, mul_div_cancel₀ _ t.property.1.ne']

namespace Route.Launch

variable {R : Route m δ} (J : R.Launch) (P Q : Tiling m) (t : Weight)

/-- Carry out the angular motion on successive levels of the cylinder. -/
def motion : E m ≃ₜ E m where
  toFun z := (J.angular P Q t (phase t z.2) z.1, z.2)
  invFun z := ((J.angular P Q t (phase t z.2)).symm z.1, z.2)
  left_inv _ := Prod.ext (Homeomorph.symm_apply_apply _ _) rfl
  right_inv _ := Prod.ext (Homeomorph.apply_symm_apply _ _) rfl
  continuous_toFun := ((J.angular_continuous P Q t).comp
    (continuous_fst.prodMk ((continuous_phase t).comp continuous_snd))).prodMk continuous_snd
  continuous_invFun := ((J.angular_inverse P Q t).comp
    (continuous_fst.prodMk ((continuous_phase t).comp continuous_snd))).prodMk continuous_snd

theorem motion_first (z : E m) :
    (J.motion P Q t z).1 = J.angular P Q t (phase t z.2) z.1 := rfl

theorem motion_level (z : E m) : (J.motion P Q t z).2 = z.2 := rfl

theorem motion_out (z : E m) (hz : z ∉ cylinder m) : J.motion P Q t z = z := by
  refine Prod.ext ?_ rfl
  rw [motion_first]
  by_cases h : 1 / 2 ≤ ‖z.1‖
  · exact J.angular_out _ _ _ _ _ h
  refine J.angular_initial _ _ _ (phase_out t ?_) _
  by_contra! h'
  exact hz ⟨by linarith, h'.1.le, h'.2.le⟩

theorem motion_mem (z : E m) : J.motion P Q t z ∈ cylinder m ↔ z ∈ cylinder m := by
  by_cases h : J.motion P Q t z ∈ cylinder m
  · exact iff_of_true h (by_contra fun hz ↦ hz (J.motion_out _ _ _ _ hz ▸ h))
  · have he := (J.motion P Q t).injective (J.motion_out P Q t _ h)
    exact iff_of_false h (fun hz ↦ h (he.symm ▸ hz))

end Route.Launch

end TopologyByExample.FixedPointIndex.Sweep
