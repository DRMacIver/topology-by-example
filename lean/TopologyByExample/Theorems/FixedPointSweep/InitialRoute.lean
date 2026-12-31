/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Start
import Mathlib.Tactic.Linarith

/-!
# An angular sweep with a small prescribed start

A constant vector of norm one sixteenth translates the centre at
the final time. At the initial time every point is stationary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Route

theorem exists_route {m : ℕ} (hm : 1 ≤ m) {δ : ℝ} (hδ : 0 < δ) :
    Nonempty (Route m δ) := by
  have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  let v : V m := fun _ ↦ 1 / 16
  have hv : ‖v‖ = 1 / 16 := by rw [pi_norm_const, Real.norm_eq_abs, abs_of_pos (by norm_num)]
  obtain ⟨e, he⟩ := initial_shift hv
  refine ⟨e, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro z
    rw [he]
    simp
  · exact ((Rules.identity univ).plus ((progress_rules m).scale (v, (0 : ℝ)))).congr
      fun z _ ↦ he z
  · intro z hz
    have hh : progress z = 0 := by
      rw [progress, cap_out hz, min_eq_right (clip_mem _).1]
    rw [he, hh, zero_smul, add_zero]
  · refine ⟨1 / 4, by norm_num, ?_, ?_⟩
    · intro x t ht
      rw [he, he, progress_start ht, progress_start (by norm_num : (0 : ℝ) ≤ 1 / 4)]
      rfl
    · intro x t ht
      have h : 3 / 4 ≤ t := by linarith
      rw [he, he, progress_end h, progress_end (by norm_num : (3 : ℝ) / 4 ≤ 1)]
      rfl
  · intro x
    rw [he, progress_start (by norm_num), zero_smul, add_zero]
    exact (dist_self x).trans_lt hδ
  · intro x hx
    rw [he, progress_end (by norm_num), cap_in (by linarith : ‖x‖ ≤ 3 / 8), one_smul]
    change 1 / 32 < dist (x + v) x
    rw [dist_eq_norm, add_sub_cancel_left, hv]
    norm_num

end Route

end TopologyByExample.FixedPointIndex.Sweep
