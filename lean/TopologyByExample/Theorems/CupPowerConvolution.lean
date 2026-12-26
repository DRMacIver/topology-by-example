/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.CupPower
public import TopologyByExample.Theorems.Consolidated.ComplexPlane
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# An extension over the product detects higher powers

Suppose the same map on two axes extends to a product. The cap
comparison giving the cup square in the complex projective plane
also computes every cup power on cross products. The resulting
formula is the binomial expansion of the sum of the two pullbacks.

The product comparison adapts the proof of the square pairing
written by Codex under the direction of Lucas Wiman.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CupPower

open ComplexPlane OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {a : Total ℚ Y →ₗ[ℚ] ℚ} (D : Cap a 1) (F : Cross ℚ X)
  (μ : C(X × X, Y)) (i : C(X, Y))

/-- Scalar additivity across the two axes on cross products of cycles. -/
@[expose] def AdditiveOnAxes : Prop :=
  ∀ x y, bd x = 0 → bd y = 0 →
    a (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug y * a (push i x) + aug x * a (push i y)

/-- In degree two, vanishing first homology suffices for scalar additivity. -/
theorem additiveOnAxes_of_two [PathConnectedSpace X]
    (hv : Subsingleton (SingularHomology ℚ X 1)) (o : X)
    (hl : ∀ x, μ (o, x) = i x) (hr : ∀ x, μ (x, o) = i x)
    (e : SingularHomology ℚ Y 2 →ₗ[ℚ] ℚ) :
    AdditiveOnAxes (a := e.comp (hc 2)) F μ i := by
  intro x y hx hy
  simp only [LinearMap.comp_apply, axes hv F μ i o hl hr x y hx hy, map_add, map_smul,
    smul_eq_mul]

/-- The cap applied to a cross product can be moved onto either factor,
up to a boundary. -/
theorem cap_cross_boundary (hp : AdditiveOnAxes (a := a) F μ i)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) :
    ∃ z, D.app μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y) -
      (F.app (ContinuousMap.id X) (ContinuousMap.id X) (D.app i x) y +
        F.app (ContinuousMap.id X) (ContinuousMap.id X) x (D.app i y)) = bd z := by
  let j := ContinuousMap.id X
  have he : μ.comp (j.prodMap j) = μ := rfl
  have h (u v : Total ℚ X) (hu : bd u = 0) (hv : bd v = 0) :
      aug ((defectOp D F μ i).app j j u v) = 0 := by
    change aug (defectMap D F μ i j j u v) = 0
    rw [defectMap_apply, he, show i.comp j = i from rfl, map_sub, map_add,
      D.augmentation, F.augmentation, F.augmentation, D.augmentation,
      D.augmentation, hp u v hu hv]
    ring
  obtain ⟨z, hz⟩ := null_op (defectOp D F μ i) 1 (one_mul _) (chainRule_defect D F μ i)
    h x y hx hy
  exact ⟨z, hz⟩

private theorem pascal (k : ℕ) (t : ℕ → ℚ) :
    ∑ j ∈ Finset.range (k + 1 + 1), ((k + 1).choose j : ℚ) * t j =
      ∑ j ∈ Finset.range (k + 1), (k.choose j : ℚ) * t (j + 1) +
        ∑ j ∈ Finset.range (k + 1), (k.choose j : ℚ) * t j := by
  have h := Finset.sum_range_succ' (fun j ↦ (k.choose j : ℚ) * t j) (k + 1)
  rw [Finset.sum_range_succ, Nat.choose_eq_zero_of_lt (Nat.lt_succ_self k),
    Nat.cast_zero, zero_mul, add_zero] at h
  rw [Finset.sum_range_succ']
  simp only [Nat.choose_succ_succ, Nat.cast_add, add_mul, Finset.sum_add_distrib,
    Nat.choose_zero_right, Nat.cast_one, one_mul] at h ⊢
  rw [h, add_assoc]

/-- The cup powers on a product satisfy a binomial convolution. -/
theorem pair_cross (hp : AdditiveOnAxes (a := a) F μ i) (k : ℕ)
    (x y : Total ℚ X) (hx : bd x = 0) (hy : bd y = 0) :
    pair D μ k (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y) =
      ∑ j ∈ Finset.range (k + 1),
        (k.choose j : ℚ) * (pair D i j x * pair D i (k - j) y) := by
  induction k generalizing x y with
  | zero => simp [pair_zero, F.augmentation]
  | succ k ih =>
    obtain ⟨z, hz⟩ := cap_cross_boundary D F μ i hp x y hx hy
    have he := congrArg (pair D μ k) hz
    rw [map_sub, map_add, pair_boundary, sub_eq_zero] at he
    rw [pair_succ, he, ih _ y (by rw [D.boundary, hx, map_zero, smul_zero]) hy,
      ih x _ hx (by rw [D.boundary, hy, map_zero, smul_zero]), pascal]
    congr 1
    · refine Finset.sum_congr rfl fun j _ ↦ ?_
      rw [Nat.succ_sub_succ_eq_sub, pair_succ]
    · refine Finset.sum_congr rfl fun j hj ↦ ?_
      have := Finset.mem_range.mp hj
      rw [show k + 1 - j = k - j + 1 by omega, pair_succ]

end TopologyByExample.CupPower
