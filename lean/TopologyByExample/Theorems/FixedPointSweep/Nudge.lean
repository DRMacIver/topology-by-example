/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Cutoff
public import TopologyByExample.Theorems.FixedPointSweep.Route
import Mathlib.Tactic.Linarith

/-!
# Small translations of an angular sweep

A translation is cut off outside the inner half of the unit cube.
Every preimage in the working cube is still computed by subtracting
the translation vector.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ}

/-- A translation cut off beyond the working region. -/
def shift (v x : V m) := x + cap x • v

@[simp] theorem shift_zero (x : V m) : shift 0 x = x := by simp [shift]

@[fun_prop] theorem continuous_shift {X : Type*} [TopologicalSpace X] {v x : X → V m}
    (hv : Continuous v) (hx : Continuous x) : Continuous fun p ↦ shift (v p) (x p) := by
  unfold shift cap tent clip
  fun_prop

theorem shift_rules (v : V m) : Rules univ (shift v) :=
  (Rules.identity _).plus ((cap_rules m).scale v)

theorem shift_out (v : V m) {x : V m} (hx : 1 / 2 ≤ ‖x‖) : shift v x = x := by
  rw [shift, cap_out hx, zero_smul, add_zero]

theorem shift_cube {v x : V m} (hv : ‖v‖ ≤ 1 / 16) (hx : ‖shift v x‖ ≤ 1 / 4) :
    shift v x = x + v := by
  have h : dist (shift v x) x ≤ ‖v‖ := by
    rw [dist_eq_norm, shift, add_sub_cancel_left]
    exact tent_smul_le _ _ _ _
  have he := abs_le.mp (abs_norm_sub_norm_le (shift v x) x)
  rw [dist_eq_norm] at h
  have hc : ‖x‖ ≤ 3 / 8 := by linarith
  rw [shift, cap_in hc, one_smul]

namespace Route

variable {δ : ℝ} (R : Route m δ)

/-- For small translations the initial and final bounds persist. -/
theorem shift_bounds :
    ∀ᶠ v : V m in 𝓝 0, (∀ x, dist (shift v (R.e (x, 0)).1) x < δ) ∧
      ∀ x, ‖x‖ ≤ 1 / 50 → 1 / 32 < dist (shift v (R.e (x, 1)).1) x := by
  have hc (r : ℝ) : Continuous (fun z : V m × V m ↦
      dist (shift z.1 (R.e (z.2, r)).1) z.2) := by fun_prop
  have h₀ : ∀ᶠ v : V m in 𝓝 0, ∀ x ∈ Metric.closedBall (0 : V m) (1 / 2),
      dist (shift v (R.e (x, 0)).1) x < δ := by
    apply (isCompact_closedBall _ _).eventually_forall_of_forall_eventually
    intro x _
    exact (hc 0).continuousAt.eventually (gt_mem_nhds (by simpa using R.start x))
  have h₁ : ∀ᶠ v : V m in 𝓝 0, ∀ x ∈ Metric.closedBall (0 : V m) (1 / 50),
      1 / 32 < dist (shift v (R.e (x, 1)).1) x := by
    apply (isCompact_closedBall _ _).eventually_forall_of_forall_eventually
    intro x hx
    exact (hc 1).continuousAt.eventually
      (lt_mem_nhds (by simpa using R.finish x (by simpa using hx)))
  filter_upwards [h₀, h₁] with v hv hw
  refine ⟨fun x ↦ ?_, fun x hx ↦ hw x (by simpa using hx)⟩
  rcases le_total ‖x‖ (1 / 2) with h | h
  · exact hv x (by simpa using h)
  · have he := R.start x
    rw [R.outside (x, 0) h] at he ⊢
    rw [shift_out _ h]
    exact he

end Route

end TopologyByExample.FixedPointIndex.Sweep
