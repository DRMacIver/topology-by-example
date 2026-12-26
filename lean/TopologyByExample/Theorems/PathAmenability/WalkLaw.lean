/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Steps
public import TopologyByExample.Theorems.PathAmenability.Products
public import TopologyByExample.Theorems.PathAmenability.Words

/-!
# The finite random walk measure

Give the starting point Haar probability and choose the successive increments
independently with a common radial density. A change of vertices by a slowly varying
path changes the square root of this joint density by a controlled amount.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology MeasureTheory

namespace TopologyByExample.PathAmenability

noncomputable section

variable {K : Type} [Group K] [MetricSpace K] [IsTopologicalGroup K] [CompactSpace K]
  [MeasurableSpace K] [BorelSpace K] {μ : Measure K} [IsProbabilityMeasure μ]
  [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] {r : ℝ} {n : ℕ}

namespace StepLaw

variable (u : StepLaw μ r)

/-- The initial letter is Haar-distributed. Subsequent letters use the step law. -/
def factor (n : ℕ) (i : Fin (n + 1)) : Weight μ :=
  if i = 0 then Weight.uniform μ else u.w

/-- Square root of the joint density in increment coordinates. -/
def law (n : ℕ) : Weight (Measure.pi (fun _ : Fin (n + 1) ↦ μ)) :=
  Weight.product (u.factor n)

omit [IsTopologicalGroup K] [BorelSpace K] [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] in
/-- The sampled walk has short steps wherever its density is nonzero. -/
theorem short [IsIsometricSMul Kᵐᵒᵖ K] (w : Word K n) (hw : (u.law n).root w ≠ 0) :
    Short w r := by
  apply short_of_steps
  intro i hi
  change (∏ j, (u.factor n j).root (w j)) ≠ 0 at hw
  have h : (u.factor n i).root (w i) ≠ 0 := Finset.prod_ne_zero_iff.mp hw i (Finset.mem_univ _)
  rw [factor, ite_eq_right hi] at h
  exact u.small _ h

omit [CompactSpace K] in
private theorem preserve_one (μ : Measure K) [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant]
    (a b : K) : MeasurePreserving (fun x ↦ a * x * b⁻¹) μ μ :=
  (measurePreserving_mul_right μ b⁻¹).comp (measurePreserving_mul_left μ a)

omit [CompactSpace K] in
/-- The two-sided change of increments preserves the reference product Haar measure. -/
theorem preserve (μ : Measure K) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant]
    [μ.IsMulRightInvariant] (a : ℕ → K) (n : ℕ) :
    MeasurePreserving (shiftWord a : Word K n → Word K n)
      (Measure.pi (fun _ ↦ μ)) (Measure.pi (fun _ ↦ μ)) :=
  measurePreserving_pi _ _ (fun _ ↦ preserve_one μ _ _)

/-- Squared change of the square root of the product density. The number of steps occurs
linearly, and the individual step size quadratically. -/
theorem change_bound (a : ℕ → K) {d : ℝ} (hd : 0 ≤ d)
    (ha : ∀ i < n, dist (a i) (a (i + 1)) ≤ d) :
    (∫ w : Word K n, ((u.law n).root w - (u.law n).root (shiftWord a w)) ^ 2
      ∂Measure.pi (fun _ ↦ μ)) ≤ (n + 1 : ℝ) * (u.C * d) ^ 2 := by
  let v (i : Fin (n + 1)) : Weight μ := (u.factor n i).shift
    ((continuous_const.mul continuous_id).mul continuous_const)
    (preserve_one μ (a i) (previous a i))
  have he (i : Fin (n + 1)) (x : K) : |(u.factor n i).root x - (v i).root x| ≤ u.C * d := by
    refine Fin.cases ?_ (fun j ↦ ?_) i
    · simpa [v, factor, Weight.shift, Weight.uniform] using mul_nonneg u.nonneg hd
    change |(u.factor n j.succ).root x -
      (u.factor n j.succ).root (a (j.val + 1) * x * (a j)⁻¹)| ≤ _
    rw [factor, ite_eq_right (Fin.succ_ne_zero _)]
    exact (u.move _ _ _).trans (mul_le_mul_of_nonneg_left
      ((dist_comm _ _).trans_le (ha _ j.isLt)) u.nonneg)
  have h := Weight.product_bound (u.factor n) v he
  rw [Fintype.card_fin, Nat.cast_succ] at h
  exact h

end StepLaw

end

end TopologyByExample.PathAmenability
