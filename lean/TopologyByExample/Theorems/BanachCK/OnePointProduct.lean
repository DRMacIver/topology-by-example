/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.CompactOpen
public import TopologyByExample.Theorems.BanachCK.C0Sum

/-!
# Continuous functions on a product with a convergent sequence

For a compact, locally compact space `W` (for example a compact Hausdorff space), the space
`C(OnePoint ℕ × W, ℝ)` of continuous real functions on the product of `W` with the convergent
sequence `OnePoint ℕ = ℕ ∪ {∞}` is isomorphic to `C(W) × c₀(C(W))`, hence (by the shift) to
`c₀(C(W))`:

`f ↦ (f(∞, ·), n ↦ f(n, ·) - f(∞, ·))`.

## Main declarations

* `BanachCK.onePointProdEquiv`: `C(OnePoint ℕ × W, ℝ) ≃L[ℝ] C(W, ℝ) × C₀(ℕ, C(W, ℝ))`.
* `BanachCK.onePointProdEquivC0`: `C(OnePoint ℕ × W, ℝ) ≃L[ℝ] C₀(ℕ, C(W, ℝ))`.

## References

A. Pełczyński, *Linear extensions, linear averagings, and their applications to linear topological
classification of spaces of continuous functions*, Dissertationes Math. 58 (1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Topology OnePoint
open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

noncomputable section

variable (W : Type*) [TopologicalSpace W] [CompactSpace W] [LocallyCompactSpace W]

/-- The forward map `f ↦ (f(∞, ·), n ↦ f(n, ·) - f(∞, ·))`. -/
def onePointDecompose (f : C(OnePoint ℕ × W, ℝ)) : C(W, ℝ) × C₀(ℕ, C(W, ℝ)) :=
  (f.curry ∞, C0.ofCofinite (fun n : ℕ => f.curry (n : OnePoint ℕ) - f.curry ∞) (by
    have h := (OnePoint.continuous_iff_from_discrete (X := ℕ) _).1 f.curry.continuous
    exact tendsto_sub_nhds_zero_iff.2 h))

variable {W}

/-- The inverse map `(g, h) ↦ ((∞, w) ↦ g w, (n, w) ↦ g w + h n w)`. -/
def onePointCompose (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) : C(OnePoint ℕ × W, ℝ) :=
  ContinuousMap.uncurry (OnePoint.continuousMapMkDiscrete (fun n : ℕ => p.1 + p.2 n) p.1 (by
    have h := (tendsto_const_nhds (x := p.1)).add (C0.tendsto_cofinite p.2)
    simpa using h))

@[simp] theorem onePointCompose_infty (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) (w : W) :
    onePointCompose p (∞, w) = p.1 w := rfl

@[simp] theorem onePointCompose_coe (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) (n : ℕ) (w : W) :
    onePointCompose p ((n : OnePoint ℕ), w) = p.1 w + p.2 n w := rfl

omit [LocallyCompactSpace W] in
@[simp] theorem onePointDecompose_fst (f : C(OnePoint ℕ × W, ℝ)) (w : W) :
    (onePointDecompose W f).1 w = f (∞, w) := rfl

omit [LocallyCompactSpace W] in
@[simp] theorem onePointDecompose_snd (f : C(OnePoint ℕ × W, ℝ)) (n : ℕ) (w : W) :
    (onePointDecompose W f).2 n w = f ((n : OnePoint ℕ), w) - f (∞, w) := rfl

variable (W)

/-- The linear equivalence behind `onePointProdEquiv`. -/
def onePointProdLinear : C(OnePoint ℕ × W, ℝ) ≃ₗ[ℝ] (C(W, ℝ) × C₀(ℕ, C(W, ℝ))) where
  toFun := onePointDecompose W
  invFun := onePointCompose
  map_add' f g := by
    refine Prod.ext (ContinuousMap.ext fun w => rfl) (ZeroAtInftyContinuousMap.ext fun n => ?_)
    ext w
    simp only [onePointDecompose_snd, ContinuousMap.add_apply, Prod.snd_add,
      add_apply]
    ring
  map_smul' c f := by
    refine Prod.ext (ContinuousMap.ext fun w => rfl) (ZeroAtInftyContinuousMap.ext fun n => ?_)
    ext w
    simp only [onePointDecompose_snd, ContinuousMap.smul_apply, Prod.smul_snd,
      smul_apply, RingHom.id_apply, smul_eq_mul]
    ring
  left_inv f := by
    ext ⟨x, w⟩
    induction x using OnePoint.rec with
    | infty => rfl
    | coe n => simp [onePointCompose_coe]
  right_inv p := by
    refine Prod.ext (ContinuousMap.ext fun w => rfl) (ZeroAtInftyContinuousMap.ext fun n => ?_)
    ext w
    simp

theorem norm_onePointDecompose_le (f : C(OnePoint ℕ × W, ℝ)) :
    ‖onePointProdLinear W f‖ ≤ 2 * ‖f‖ := by
  change ‖onePointDecompose W f‖ ≤ _
  rw [Prod.norm_def, max_le_iff]
  have key : ∀ x w, |f (x, w)| ≤ ‖f‖ := fun x w => by
    simpa using ContinuousMap.norm_coe_le_norm f (x, w)
  refine ⟨?_, ?_⟩
  · refine (ContinuousMap.norm_le _ (by positivity)).2 fun w => ?_
    simp only [Real.norm_eq_abs]
    exact (key ∞ w).trans (by linarith [norm_nonneg f])
  · refine (C0.norm_le (by positivity)).2 fun n => ?_
    refine (ContinuousMap.norm_le _ (by positivity)).2 fun w => ?_
    change ‖f ((n : OnePoint ℕ), w) - f (∞, w)‖ ≤ _
    rw [Real.norm_eq_abs]
    calc |f ((n : OnePoint ℕ), w) - f (∞, w)| ≤ |f ((n : OnePoint ℕ), w)| + |f (∞, w)| :=
          abs_sub _ _
      _ ≤ 2 * ‖f‖ := by linarith [key (n : OnePoint ℕ) w, key ∞ w]

theorem norm_onePointCompose_le (p : C(W, ℝ) × C₀(ℕ, C(W, ℝ))) :
    ‖(onePointProdLinear W).symm p‖ ≤ 2 * ‖p‖ := by
  refine (ContinuousMap.norm_le _ (by positivity)).2 ?_
  rintro ⟨x, w⟩
  have h1 : ‖p.1 w‖ ≤ ‖p‖ := (ContinuousMap.norm_coe_le_norm p.1 w).trans (le_max_left _ _)
  have h2 : ∀ n, ‖p.2 n w‖ ≤ ‖p‖ := fun n =>
    ((ContinuousMap.norm_coe_le_norm (p.2 n) w).trans (C0.norm_apply_le p.2 n)).trans
      (le_max_right _ _)
  change ‖onePointCompose p (x, w)‖ ≤ _
  induction x using OnePoint.rec with
  | infty =>
    simp only [onePointCompose_infty]
    linarith [norm_nonneg p]
  | coe n =>
    rw [onePointCompose_coe]
    calc ‖p.1 w + p.2 n w‖ ≤ ‖p.1 w‖ + ‖p.2 n w‖ := norm_add_le _ _
      _ ≤ 2 * ‖p‖ := by linarith [h1, h2 n]

/-- `C(OnePoint ℕ × W, ℝ) ≃L C(W, ℝ) × c₀(C(W, ℝ))`. -/
def onePointProdEquiv : C(OnePoint ℕ × W, ℝ) ≃L[ℝ] (C(W, ℝ) × C₀(ℕ, C(W, ℝ))) where
  toLinearEquiv := onePointProdLinear W
  continuous_toFun := AddMonoidHomClass.continuous_of_bound (onePointProdLinear W) 2
    (norm_onePointDecompose_le W)
  continuous_invFun := AddMonoidHomClass.continuous_of_bound (onePointProdLinear W).symm 2
    (norm_onePointCompose_le W)

/-- `C(OnePoint ℕ × W, ℝ) ≃L c₀(C(W, ℝ))`. -/
def onePointProdEquivC0 : C(OnePoint ℕ × W, ℝ) ≃L[ℝ] C₀(ℕ, C(W, ℝ)) :=
  (onePointProdEquiv W).trans C0.shiftEquiv

end

end BanachCK

end TopologyByExample
