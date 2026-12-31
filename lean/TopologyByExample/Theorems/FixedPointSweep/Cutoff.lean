/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Tent

/-!
# Finite affine formulas for cutoff translations

The angular translations use the maximum norm. Both the distance
factor and the truncation of the time coordinate are finite affine
selections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {X : Type*} [AddCommGroup X] [Module ℝ X] {S : Set X}

theorem Rules.clip {f : X → ℝ} (h : Rules S f) : Rules S (fun x ↦ clip (f x)) :=
  (Rules.const S (0 : ℝ)).maximum ((Rules.const S (1 : ℝ)).minimum h)

theorem Rules.tent {f : X → V m} (h : Rules S f) (r d : ℝ) :
    Rules S (fun x ↦ tent r d (f x)) := by
  simpa only [Sweep.tent, smul_eq_mul, div_eq_inv_mul] using
    (Rules.mul d⁻¹ ((Rules.const S (r + d)).sub h.sup_norm)).clip

/-- Spatial cutoff for the angular translations. -/
def cap (x : V m) := tent (3 / 8) (1 / 8) x

theorem cap_mem (x : V m) : cap x ∈ Icc (0 : ℝ) 1 := clip_mem _

theorem cap_in {x : V m} (hx : ‖x‖ ≤ 3 / 8) : cap x = 1 :=
  tent_in (by norm_num) hx

theorem cap_out {x : V m} (hx : 1 / 2 ≤ ‖x‖) : cap x = 0 :=
  tent_out (by norm_num) (by linarith)

theorem cap_estimate (x y : V m) : |cap x - cap y| ≤ 8 * dist x y := by
  apply (tent_estimate (show (0 : ℝ) < 1 / 8 by norm_num) (3 / 8) x y).trans
  linarith

theorem cap_rules (m : ℕ) : Rules univ (cap (m := m)) :=
  (Rules.identity univ).tent _ _

end TopologyByExample.FixedPointIndex.Sweep
