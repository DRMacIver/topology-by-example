/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.Ordered
public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Algebra.Order.Module.PositiveLinearMap
import Mathlib.Analysis.Convex.Cone.Extension
import Mathlib.Tactic.Linarith

/-!
# Positive decomposition of real functionals on C(K)

On pairs of functions with constant sum c, add the product of c and
the norm of the functional to its value at the first function. This
is positive on the positive cone. A Riesz extension on the product
gives the desired positive functionals on the two coordinate axes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

variable {K : Type*} [TopologicalSpace K] [CompactSpace K]

private def constantSum (k : K) : Submodule ℝ (C(K, ℝ) × C(K, ℝ)) where
  carrier := {z | ∀ i, z.1 i + z.2 i = z.1 k + z.2 k}
  zero_mem' _ := rfl
  add_mem' {x y} hx hy i := by
    simp only [Prod.fst_add, Prod.snd_add, ContinuousMap.add_apply]
    rw [add_add_add_comm, hx i, hy i, add_add_add_comm]
  smul_mem' a x hx i := by
    simp only [Prod.smul_fst, Prod.smul_snd, ContinuousMap.smul_apply]
    rw [← smul_add, ← smul_add, hx i]

private theorem exists_positive_extension (k : K) (φ : StrongDual ℝ C(K, ℝ)) :
    ∃ L : (C(K, ℝ) × C(K, ℝ)) →ₗ[ℝ] ℝ,
      (∀ x, L (x, -x) = φ x) ∧ ∀ z, 0 ≤ z → 0 ≤ L z := by
  let P := constantSum k
  let f : (C(K, ℝ) × C(K, ℝ)) →ₗ.[ℝ] ℝ :=
    ⟨P, { toFun := fun z ↦ φ z.val.1 + ‖φ‖ * (z.val.1 k + z.val.2 k)
          map_add' := by
            intro x y
            simp only [Submodule.coe_add, Prod.fst_add, Prod.snd_add, map_add,
              ContinuousMap.add_apply]
            ring
          map_smul' := by
            intro a x
            simp only [Submodule.coe_smul_of_tower, Prod.smul_fst, Prod.smul_snd, map_smul,
              ContinuousMap.smul_apply, RingHom.id_apply, smul_eq_mul]
            ring }⟩
  have hp (z : f.domain) (hz : 0 ≤ z.val) : 0 ≤ f z := by
    have hz₁ : ∀ i, 0 ≤ z.val.1 i := hz.1
    have hz₂ : ∀ i, 0 ≤ z.val.2 i := hz.2
    have h : ‖z.val.1‖ ≤ z.val.1 k + z.val.2 k := by
      refine (ContinuousMap.norm_le _ (add_nonneg (hz₁ k) (hz₂ k))).mpr fun i ↦ ?_
      rw [Real.norm_of_nonneg (hz₁ i), ← z.property i]
      exact le_add_of_nonneg_right (hz₂ i)
    have he := (neg_le_abs _).trans ((φ.le_opNorm z.val.1).trans
      (mul_le_mul_of_nonneg_left h (norm_nonneg _)))
    exact neg_le_iff_add_nonneg'.mp he
  have hd (z : C(K, ℝ) × C(K, ℝ)) : ∃ w : f.domain, 0 ≤ w.val + z := by
    let c := ContinuousMap.const K ‖z‖
    refine ⟨⟨(c, c), fun _ ↦ rfl⟩, ?_, ?_⟩
    · intro i
      exact neg_le_iff_add_nonneg.mp ((neg_le_abs _).trans
        ((z.1.norm_coe_le_norm i).trans (norm_fst_le z)))
    · intro i
      exact neg_le_iff_add_nonneg.mp ((neg_le_abs _).trans
        ((z.2.norm_coe_le_norm i).trans (norm_snd_le z)))
  let cone : PointedCone ℝ (C(K, ℝ) × C(K, ℝ)) :=
    { carrier := {z | 0 ≤ z}
      zero_mem' := show 0 ≤ (0 : C(K, ℝ) × C(K, ℝ)) from le_rfl
      add_mem' := fun ha hb ↦ ⟨fun i ↦ add_nonneg (ha.1 i) (hb.1 i),
        fun i ↦ add_nonneg (ha.2 i) (hb.2 i)⟩
      smul_mem' := fun a z hz ↦ ⟨fun i ↦ mul_nonneg a.property (hz.1 i),
        fun i ↦ mul_nonneg a.property (hz.2 i)⟩ }
  obtain ⟨L, he, hp'⟩ := riesz_extension cone f hp hd
  refine ⟨L, fun x ↦ ?_, hp'⟩
  have hx : (x, -x) ∈ f.domain := by
    intro i
    simp
  rw [he ⟨_, hx⟩]
  change φ x + ‖φ‖ * (x k + -x k) = φ x
  simp

/-- Every continuous linear functional on C(K,ℝ) is a difference of
positive linear functionals. -/
theorem exists_positive_sub_positive (φ : StrongDual ℝ C(K, ℝ)) :
    ∃ P Q : C(K, ℝ) →ₚ[ℝ] ℝ, ∀ x, φ x = P x - Q x := by
  cases isEmpty_or_nonempty K with
  | inl _ =>
    refine ⟨0, 0, fun x ↦ ?_⟩
    simp [Subsingleton.elim x 0]
  | inr h =>
    obtain ⟨L, he, hp⟩ := exists_positive_extension h.some φ
    have hm {x y : C(K, ℝ) × C(K, ℝ)} (hxy : x ≤ y) : L x ≤ L y := by
      rw [← sub_nonneg, ← map_sub]
      exact hp _ ⟨fun i ↦ sub_nonneg.mpr (hxy.1 i), fun i ↦ sub_nonneg.mpr (hxy.2 i)⟩
    let P : C(K, ℝ) →ₚ[ℝ] ℝ :=
      { L.comp (LinearMap.inl ℝ _ _) with monotone' := fun _ _ hx ↦ hm ⟨hx, le_rfl⟩ }
    let Q : C(K, ℝ) →ₚ[ℝ] ℝ :=
      { L.comp (LinearMap.inr ℝ _ _) with monotone' := fun _ _ hx ↦ hm ⟨le_rfl, hx⟩ }
    refine ⟨P, Q, fun x ↦ ?_⟩
    change φ x = L (x, 0) - L (0, x)
    rw [← map_sub, Prod.mk_sub_mk, sub_zero, zero_sub, he]

end TopologyByExample.Banach
