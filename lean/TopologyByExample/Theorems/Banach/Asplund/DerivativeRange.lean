/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Separability of the range of the Fréchet derivative

For every tolerance, split the domain into countably many sets according
to a radius on which the first-order error is small. At nearby points of
the same set compare the two linear approximations at a common test point.
This bounds the operator norm of their difference uniformly. Countable
dense subsets of these sets give countably many approximating derivatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric TopologicalSpace

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- The uniform first-order approximation criterion for Fréchet differentiability. -/
theorem hasFDerivAt_iff_error_bound {f : E → F} {L : E →L[ℝ] F} {x : E} :
    HasFDerivAt f L x ↔ ∀ ε : ℝ, 0 < ε →
      ∃ δ : ℝ, 0 < δ ∧ ∀ h : E, ‖h‖ < δ → ‖f (x + h) - f x - L h‖ ≤ ε * ‖h‖ := by
  simp only [hasFDerivAt_iff_isLittleO_nhds_zero, Asymptotics.isLittleO_iff,
    eventually_nhds_iff_ball, mem_ball, dist_zero_right]

/-- Two linear approximations with the same error bound on equal-radius balls
have close linear parts if each centre is inside the other half-ball. -/
theorem norm_sub_le_of_error_bound {f : E → F} {x y : E} {A B : E →L[ℝ] F}
    {η r : ℝ} (hη : 0 < η) (hr : 0 < r) (hxy : dist x y < r)
    (hx : ∀ h, ‖h‖ ≤ 2 * r → ‖f (x + h) - f x - A h‖ ≤ η * ‖h‖)
    (hy : ∀ h, ‖h‖ ≤ 2 * r → ‖f (y + h) - f y - B h‖ ≤ η * ‖h‖) :
    ‖A - B‖ ≤ 4 * η := by
  refine ContinuousLinearMap.opNorm_le_of_unit_norm (by positivity) fun v hv ↦ ?_
  let z := r • v
  let d := y - x
  have hz : ‖z‖ = r := by unfold z; rw [norm_smul_of_nonneg hr.le, hv, mul_one]
  have hd : ‖d‖ ≤ r := by unfold d; rw [← dist_eq_norm, dist_comm]; exact hxy.le
  have hdz : ‖d + z‖ ≤ 2 * r := (norm_add_le d z).trans (by linarith)
  have he : r • ((A - B) v) =
      (f (y + z) - f y - B z) + (f (x + d) - f x - A d) -
        (f (x + (d + z)) - f x - A (d + z)) := by
    rw [← add_assoc x d z, show x + d = y from add_sub_cancel .., map_add, sub_apply]
    simp only [z, map_smul, smul_sub]
    abel
  apply le_of_mul_le_mul_left _ hr
  rw [← norm_smul_of_nonneg hr.le, he]
  calc
    _ ≤ _ := norm_sub_le _ _
    _ ≤ (η * ‖z‖ + η * ‖d‖) + η * ‖d + z‖ :=
      add_le_add ((norm_add_le _ _).trans (add_le_add (hy _ (by linarith)) (hx _ (by linarith))))
        (hx _ hdz)
    _ ≤ r * (4 * η) := by
      rw [hz]
      linarith [mul_le_mul_of_nonneg_left hd hη.le, mul_le_mul_of_nonneg_left hdz hη.le]

/-- Fréchet derivatives on any subset of a separable domain have separable
range in the operator norm, without any continuity assumption on the derivative. -/
theorem isSeparable_image_derivative [SeparableSpace E] {s : Set E}
    {f : E → F} {D : E → E →L[ℝ] F} (hf : ∀ x ∈ s, HasFDerivAt f (D x) x) :
    IsSeparable (D '' s) := by
  let t (n : ℕ) := 1 / ((n : ℝ) + 1)
  have ht (n : ℕ) : 0 < t n := by unfold t; positivity
  let S (k n : ℕ) := {x ∈ s | ∀ h, ‖h‖ ≤ 2 * t n →
    ‖f (x + h) - f x - D x h‖ ≤ t k * ‖h‖}
  choose U hU hs hd using fun k n ↦ exists_countable_dense_subset (S k n)
  refine ⟨⋃ k, ⋃ n, D '' U k n,
    countable_iUnion fun k ↦ countable_iUnion fun n ↦ (hU k n).image D, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < ε / 4 by positivity)
  obtain ⟨δ, hδ, h⟩ := hasFDerivAt_iff_error_bound.mp (hf x hx) (t k) (ht k)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hδ)
  change t k < ε / 4 at hk
  change t n < δ / 2 at hn
  have hx' : x ∈ S k n := ⟨hx, fun v hv ↦ h v (by linarith)⟩
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp (hd k n hx') (t n) (ht n)
  refine ⟨D y, mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hy⟩⟩, ?_⟩
  rw [dist_eq_norm]
  exact (norm_sub_le_of_error_bound (ht k) (ht n) hxy hx'.2 (hs k n hy).2).trans_lt
    (by linarith)

/-- The Fréchet derivative of a differentiable map on a separable real normed space
has norm-separable range. -/
theorem isSeparable_range_fderiv [SeparableSpace E] {f : E → F} (hf : Differentiable ℝ f) :
    IsSeparable (range (fderiv ℝ f)) := by
  simpa only [image_univ] using
    isSeparable_image_derivative (s := univ) (fun x _ ↦ (hf x).hasFDerivAt)

end TopologyByExample.Banach
