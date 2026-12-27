/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.LineBound
public import TopologyByExample.Theorems.Banach.Shrinking.Perturbation

/-!
# Homeomorphisms supported on lines of prescribed directions

A displacement whose size is contractive along each line is invertible.
The fixed-point argument takes place in the real line and so works in
a topological vector space without completeness or normability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Shrinking

open scoped NNReal unitInterval

universe u v w z

variable {X : Type*} [MetricSpace X] [AddCommGroup X] [Module ℝ X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X]

omit [MetricSpace X] [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] in
private theorem on_line {b : X × X → ℝ}
    (hb : ∀ x d (t : ℝ), b (x + t • d, d) ≤ b (x, d) + |t| / 2) (x d : X) :
    LipschitzWith (1 / 2 : ℝ≥0) (fun t : ℝ ↦ -b (x + t • d, d)) := by
  have h (u v : ℝ) : b (x + u • d, d) ≤ b (x + v • d, d) + |u - v| / 2 := by
    have he : x + v • d + (u - v) • d = x + u • d := by
      rw [add_assoc, sub_smul, add_sub_cancel]
    simpa only [he] using hb (x + v • d) d (u - v)
  refine LipschitzWith.of_dist_le_mul fun u v ↦ ?_
  rw [dist_neg_neg, Real.dist_eq, Real.dist_eq]
  push_cast
  have hh := h v u
  rw [abs_sub_comm v u] at hh
  apply abs_le.mpr
  constructor <;> linarith [h u v]

theorem exists_line_motion {P : Type*} [TopologicalSpace P] {d : P → X} (hd : Continuous d)
    {b : X × X → ℝ} (hc : Continuous b)
    (hb : ∀ x d (t : ℝ), b (x + t • d, d) ≤ b (x, d) + |t| / 2) :
    ∃ e : X × P ≃ₜ X × P, ∀ x p, e (x, p) = (x + b (x, d p) • d p, p) := by
  let f (u : X × P) (t : ℝ) := -b (u.1 + t • d u.2, d u.2)
  have hf (u) : ContractingWith (1 / 2 : ℝ≥0) (f u) :=
    ⟨by norm_num, on_line hb u.1 (d u.2)⟩
  let a (u) := ContractingWith.fixedPoint (f u) (hf u)
  have ha : Continuous a := continuous_fixedPoint hf (fun t ↦ by unfold f; fun_prop)
  refine ⟨{ toFun := fun u ↦ (u.1 + b (u.1, d u.2) • d u.2, u.2)
            invFun := fun u ↦ (u.1 + a u • d u.2, u.2)
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := by fun_prop
            continuous_invFun := by fun_prop }, fun _ _ ↦ rfl⟩
  · rintro ⟨x, p⟩
    have he : a (x + b (x, d p) • d p, p) = -b (x, d p) :=
      ((hf _).fixedPoint_unique (show IsFixedPt _ (-b (x, d p)) from by
        simp [IsFixedPt, f])).symm
    exact Prod.ext (by dsimp only; rw [he]; simp) rfl
  rintro ⟨y, p⟩
  have he : -b (y + a (y, p) • d p, d p) = a (y, p) := (hf (y, p)).fixedPoint_isFixedPt
  have he' := neg_eq_iff_eq_neg.mp he
  exact Prod.ext (by dsimp only; rw [he']; simp) rfl

end TopologyByExample.Banach.Shrinking
