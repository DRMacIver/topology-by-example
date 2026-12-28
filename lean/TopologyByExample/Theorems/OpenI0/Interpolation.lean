/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Step
public import TopologyByExample.Theorems.OpenI0.Residual
public import TopologyByExample.Theorems.OpenI0.Flatten

/-!
# Local interpolation on the circle

If finite sums of characters approximate every bounded complex function
on a set of integers, an absolutely convergent series supported in any
prescribed nonempty open set of the circle can interpolate it exactly.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


theorem integer_character (χ : ℤ → Circle) (h : ∀ i j, χ (i + j) = χ i * χ j) (n : ℤ) :
    χ n = χ 1 ^ n := by
  induction n using Int.induction_on with
  | zero =>
    rw [zpow_zero]
    apply mul_left_cancel (a := χ 0)
    rw [mul_one, ← h, add_zero]
  | succ n ih => rw [h, ih, zpow_add, zpow_one]
  | pred n ih =>
    apply mul_right_cancel (b := χ 1)
    rw [← h, sub_add_cancel, ih, ← zpow_add_one, sub_add_cancel]

theorem Raw.interpolate {E : Set ℤ} (h : Raw E) {U : Set Circle}
    (hu : IsOpen U) (hn : U.Nonempty)
    (f : E → ℂ) (hf : ∃ M : ℝ, ∀ n, ‖f n‖ ≤ M) :
    ∃ (c : ℕ → ℂ) (z : ℕ → Circle), (∀ i, z i ∈ U) ∧
      Summable (fun i ↦ ‖c i‖) ∧ ∀ n : E,
        HasSum (fun i ↦ c i * wave (z i) n.val) (f n) := by
  obtain ⟨w, hw⟩ := hn
  obtain ⟨M, hm⟩ := hf
  obtain ⟨C, hc⟩ := h.openStep hu hw
  obtain ⟨p, hp, hpm, hpe⟩ := hc.series (show 0 < max M 1 from lt_max_of_lt_right zero_lt_one)
    (fun n ↦ (hm n).trans (le_max_left _ _))
  exact flatten p hp hpm hpe hw

end
end TopologyByExample.OpenI0
