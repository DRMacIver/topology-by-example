/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Data
public import TopologyByExample.Theorems.OpenI0.Circle
import Mathlib.Tactic.Ring

/-!
# Moving each atom to the identity neighbourhood

Adjust the coefficient by a unit complex number close to the missing
factor of the character. The resulting error is bounded by the mass
times the accuracy of these factors.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


variable {m : ℕ} {a : Fin m → ℂ} {c z d : Fin m → Circle} {V : Set Circle}
  {K δ : ℝ}

/-- Divide the atoms by their centres and adjust the coefficients. -/
def twist (a : Fin m → ℂ) (z c d : Fin m → Circle) : Trig :=
  tuple (fun i ↦ a i * (d i : ℂ)) (fun i ↦ z i / c i)

theorem twist_inside (a : Fin m → ℂ) (d : Fin m → Circle) (hz : ∀ i, z i / c i ∈ V) :
    (twist a z c d).Inside V := hz

theorem twist_mass (ha : ∀ i, ‖a i‖ ≤ K) (z c d : Fin m → Circle) :
    (twist a z c d).mass ≤ m * K := by
  refine tuple_mass _ fun i ↦ ?_
  simpa [norm_mul] using ha i

theorem twist_error (ha : ∀ i, ‖a i‖ ≤ K) (z : Fin m → Circle) (n : ℤ)
    (hd : ∀ i, dist (c i ^ n) (d i) ≤ δ) :
    ‖(tuple a z).eval n - (twist a z c d).eval n‖ ≤ m * K * δ := by
  change ‖∑ i, a i * wave (z i) n -
    ∑ i, a i * (d i : ℂ) * wave (z i / c i) n‖ ≤ _
  have he (i : Fin m) : a i * wave (z i) n - a i * (d i : ℂ) * wave (z i / c i) n =
      a i * wave (z i / c i) n * (wave (c i) n - (d i : ℂ)) := by
    have h : wave (z i / c i) n * wave (c i) n = wave (z i) n := by
      rw [← wave_mul, div_mul_cancel]
    rw [← h]
    ring
  rw [← Finset.sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  have hδ (i) : ‖wave (c i) n - (d i : ℂ)‖ ≤ δ := by
    simpa only [dist_coe, wave] using hd i
  calc
    _ ≤ ∑ _i : Fin m, K * δ := by
      refine Finset.sum_le_sum fun i _ ↦ ?_
      rw [he, norm_mul, norm_mul, norm_wave, mul_one]
      exact mul_le_mul (ha i) (hδ i) (norm_nonneg _) ((norm_nonneg _).trans (ha i))
    _ = _ := by simp [mul_assoc]

end
end TopologyByExample.OpenI0
