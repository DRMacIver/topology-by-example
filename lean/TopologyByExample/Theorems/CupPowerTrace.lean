/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupPowerDetector
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Power traces from cup powers

On one-dimensional rational homology the trace determines the action.
A class whose k-th power pairs nontrivially therefore relates traces in
degrees two and 2k. The resulting Lefschetz number is a geometric sum
when these are all the nonzero positive homology groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CupPower

open ComplexPlane OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {e : SingularHomology ℚ Y 2 →ₗ[ℚ] ℚ} {D : Cap (e.comp (hc 2)) 1}

/-- A nonzero k-th power determines the action on a line in degree 2k. -/
theorem trace_of_detector [Nonempty X] {k : ℕ} {p : C(X, Y)} (d : Detector D p k)
    (h₂ : Module.finrank ℚ (SingularHomology ℚ X 2) = 1)
    (hk : Module.finrank ℚ (SingularHomology ℚ X (2 * k)) = 1)
    (f : C(X, X)) : tr f (2 * k) = tr f 2 ^ k := by
  have h (x : Total ℚ X) (hx : bd x = 0) :
      e (hc 2 (push (p.comp f) x)) = tr f 2 * e (hc 2 (push p x)) := by
    have ha : singularHomologyMap ℚ f 2 (hc 2 x) = tr f 2 • hc 2 x :=
      trace_action h₂ (singularHomologyMap ℚ f 2).hom _
    rw [hc_push _ _ _ hx, hc_push _ _ _ hx, singularHomologyMap_comp,
      CategoryTheory.ConcreteCategory.comp_apply, ha, map_smul, map_smul, smul_eq_mul]
  have hs := pair_scale D (p.comp f) p (tr f 2) h k d.chain d.cycle
  rw [← pair_push, eval_push hk f _ (pair_boundary D p k) d.chain d.cycle d.degree] at hs
  exact mul_right_cancel₀ d.leading hs

/-- When all powers are detected in degrees zero through 2d and there
is no other homology, the Lefschetz number is a geometric sum. -/
theorem number_of_traces [PathConnectedSpace X] {d : ℕ}
    (hv : ∀ j, 1 ≤ j → (Odd j ∨ 2 * d < j) → Subsingleton (SingularHomology ℚ X j))
    (f : C(X, X)) (hf : ∀ i, 1 ≤ i → i ≤ d → tr f (2 * i) = tr f 2 ^ i) :
    Lefschetz.number f = ∑ i ∈ Finset.range (d + 1), tr f 2 ^ i := by
  let S := (Finset.range (d + 1)).image fun i ↦ 2 * i
  have he : S ⊆ Finset.range (2 * d + 1) := by
    intro n hn
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hn
    have := Finset.mem_range.mp hi
    exact Finset.mem_range.mpr (by omega)
  have hz (n : ℕ) (_ : n ∈ Finset.range (2 * d + 1)) (h : n ∉ S) :
      (-1 : ℚ) ^ n * tr f n = 0 := by
    have ho : Odd n := by
      rcases Nat.even_or_odd n with ⟨k, hk⟩ | h'
      · have := Finset.mem_range.mp ‹n ∈ Finset.range (2 * d + 1)›
        exact (h (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (by omega), by omega⟩)).elim
      · exact h'
    rw [trace_vanish f n (hv n ho.pos (Or.inl ho)), mul_zero]
  rw [Lefschetz.number_eq_sum f (2 * d) (fun j hj ↦ hv j (by omega) (Or.inr hj))]
  change ∑ n ∈ Finset.range (2 * d + 1), (-1 : ℚ) ^ n * tr f n = _
  rw [← Finset.sum_subset he hz, Finset.sum_image (by
    intro i hi j hj h
    change 2 * i = 2 * j at h
    omega)]
  apply Finset.sum_congr rfl
  intro i hi
  have := Finset.mem_range.mp hi
  rw [pow_mul, neg_one_sq, one_pow, one_mul]
  rcases Nat.eq_zero_or_pos i with rfl | h
  · rw [mul_zero, trace_zero_degree, pow_zero]
  · exact hf i h (by omega)

end TopologyByExample.CupPower
