/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Coordinates
import TopologyByExample.Theorems.BrownMonotoneEngulfing
import Mathlib.Tactic.Linarith

/-!
# Expanding a neighbourhood of the top pole

Two independent changes of scale, one on the angular radius and one
on the height, send the complement of a small pole neighbourhood close
to the sides or bottom of the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

open BrownMonotone

/-- Reparametrize the cube to push the complement of a pole neighbourhood
against the other faces. -/
theorem stretch_bounded (m : ℕ) {b : ℝ} (hb : 0 < b) (hb' : b < 1) :
    ∃ B : E m ≃ₜ E m, (∀ x, dist (B x) x ≤ 2) ∧ (∀ x, ‖B x‖ ≤ 1 ↔ ‖x‖ ≤ 1) ∧
      ∀ x, ‖x‖ ≤ 1 → b < dist x (0, 1) →
        99 / 100 < ‖(B x).1‖ ∨ (B x).2 < -(99 / 100) := by
  let R := bendOrderIso 0 b (99 / 100) 1 hb hb' (by norm_num) (by norm_num)
  let T := bendOrderIso (-1) (1 - b) (-(99 / 100)) 1
    (by linarith) (by linarith) (by norm_num) (by norm_num)
  have hR : R 0 = 0 := bendOrderIso_apply_le _ _ _ _ _ _ _ _ le_rfl
  have hR' : R 1 = 1 := bendOrderIso_apply_ge _ _ _ _ _ _ _ _ le_rfl
  have hR'' : R b = 99 / 100 := bendOrderIso_apply_middle _ _ _ _ _ _ _ _
  have hT : T (-1) = -1 := bendOrderIso_apply_le _ _ _ _ _ _ _ _ le_rfl
  have hT' : T 1 = 1 := bendOrderIso_apply_ge _ _ _ _ _ _ _ _ le_rfl
  have hT'' : T (1 - b) = -(99 / 100) := bendOrderIso_apply_middle _ _ _ _ _ _ _ _
  let B : E m ≃ₜ E m := (radialHomeomorph R hR).prodCongr T.toHomeomorph
  have hBu (x : E m) : ‖(B x).1‖ = R ‖x.1‖ := norm_radialMap R hR x.1
  have hBt (x : E m) : (B x).2 = T x.2 := rfl
  refine ⟨B, fun x ↦ ?_, fun x ↦ ?_, fun x hx h ↦ ?_⟩
  · rw [Prod.dist_eq]
    apply max_le
    · rcases le_total 1 ‖x.1‖ with h | h
      · have he : (B x).1 = x.1 := radialHomeomorph_eq_self R hR
          (bendOrderIso_apply_ge _ _ _ _ _ _ _ _ h)
        rw [he, dist_self]
        norm_num
      have ht := R.monotone h
      rw [hR'] at ht
      exact (dist_le_norm_add_norm _ _).trans (by rw [hBu]; linarith)
    · rw [hBt, Real.dist_eq]
      by_cases h : x.2 ≤ -1
      · rw [show T x.2 = x.2 from bendOrderIso_apply_le _ _ _ _ _ _ _ _ h, sub_self, abs_zero]
        norm_num
      by_cases k : 1 ≤ x.2
      · rw [show T x.2 = x.2 from bendOrderIso_apply_ge _ _ _ _ _ _ _ _ k, sub_self, abs_zero]
        norm_num
      exact abs_le.mpr (by constructor <;>
        linarith [T.monotone (not_le.mp h).le, T.monotone (not_le.mp k).le])
  · have h₁ : R ‖x.1‖ ≤ 1 ↔ ‖x.1‖ ≤ 1 := by simpa only [hR'] using
      (R.le_iff_le (x := ‖x.1‖) (y := 1))
    have h₂ : T x.2 ≤ 1 ↔ x.2 ≤ 1 := by simpa only [hT'] using
      (T.le_iff_le (x := x.2) (y := 1))
    have h₃ : -1 ≤ T x.2 ↔ -1 ≤ x.2 := by simpa only [hT] using
      (T.le_iff_le (x := -1) (y := x.2))
    simp only [Prod.norm_def, hBu, hBt, Real.norm_eq_abs, max_le_iff, abs_le, h₁, h₂, h₃]
  · rw [Prod.dist_eq] at h
    change b < max (dist x.1 0) (dist x.2 1) at h
    rw [dist_zero_right, Real.dist_eq] at h
    rcases lt_max_iff.mp h with h | h
    · left
      rw [hBu, ← hR'']
      exact R.strictMono h
    right
    rw [hBt, ← hT'']
    apply T.strictMono
    rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, abs_le] at hx
    rw [abs_of_nonpos (sub_nonpos.mpr hx.2.2)] at h
    linarith

/-- Push the complement of a pole neighbourhood against the other faces. -/
theorem stretch (m : ℕ) {b : ℝ} (hb : 0 < b) (hb' : b < 1) :
    ∃ B : E m ≃ₜ E m, (∀ x, ‖B x‖ ≤ 1 ↔ ‖x‖ ≤ 1) ∧
      ∀ x, ‖x‖ ≤ 1 → b < dist x (0, 1) →
        99 / 100 < ‖(B x).1‖ ∨ (B x).2 < -(99 / 100) := by
  obtain ⟨B, _, h⟩ := stretch_bounded m hb hb'
  exact ⟨B, h⟩

end TopologyByExample.FixedPointIndex.Sweep
