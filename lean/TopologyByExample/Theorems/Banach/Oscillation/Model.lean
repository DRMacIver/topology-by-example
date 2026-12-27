/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Oscillation.Diagonal

/-!
# Finite-dimensional models for strong rotation tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Oscillation

open scoped RealInnerProductSpace
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Compress finitely many isometries to one finite-dimensional space, exactly
on the specified vectors. -/
theorem finite_model (F : Finset H) (A : Finset (H ≃ₗᵢ[ℝ] H)) :
    ∃ V : Submodule ℝ H, FiniteDimensional ℝ V ∧
      ∃ p : F → V, (∀ x, (p x : H) = x.val) ∧
      ∃ R : A → V ≃ₗᵢ[ℝ] V, ∀ a x, (R a (p x) : H) = a.val x.val := by
  let S := (F : Set H) ∪ ⋃ a : A, a.val '' (F : Set H)
  have hs : S.Finite := F.finite_toSet.union (finite_iUnion fun _ ↦ F.finite_toSet.image _)
  let V := Submodule.span ℝ S
  let p (x : F) : V := ⟨x, Submodule.subset_span (Or.inl x.property)⟩
  let q (a : A) (x : F) : V :=
    ⟨a.val x.val, Submodule.subset_span (Or.inr (mem_iUnion.mpr ⟨a, x, x.property, rfl⟩))⟩
  have hg (a : A) (x : F) (_ : x ∈ Finset.univ) (y : F) (_ : y ∈ Finset.univ) :
      ⟪p x, p y⟫ = ⟪q a x, q a y⟫ :=
    (a.val.inner_map_map x.val y.val).symm
  choose R hR using fun a ↦ match_gram p (q a) Finset.univ (hg a)
  exact ⟨V, FiniteDimensional.span_of_finite _ hs, p, fun _ ↦ rfl, R, fun a x ↦
    congrArg Subtype.val (hR a x (Finset.mem_univ _))⟩

/-- Extend a linear isometry on a finite-dimensional subspace to a surjective
linear isometry of the whole space. -/
theorem extend_finite {V : Submodule ℝ H} [FiniteDimensional ℝ V] (f : V →ₗᵢ[ℝ] H) :
    ∃ T : H ≃ₗᵢ[ℝ] H, ∀ x : V, T x = f x := by
  let b := Module.finBasis ℝ V
  obtain ⟨T, hT⟩ := match_gram (fun i ↦ (b i : H)) (fun i ↦ f (b i)) Finset.univ
    (fun i _ j _ ↦ (f.inner_map_map _ _).symm)
  have he : T.toLinearEquiv.toLinearMap.comp V.subtype = f.toLinearMap :=
    b.ext fun i ↦ hT i (Finset.mem_univ _)
  exact ⟨T, fun x ↦ LinearMap.congr_fun he x⟩

/-- Lift a product of rotation groups to the large space, realizing the cost
formula on the subspace and intertwining the diagonal action there. -/
theorem diagonal_model (hi : ¬ FiniteDimensional ℝ H) (V : Submodule ℝ H)
    [FiniteDimensional ℝ V] {n : ℕ} (hn : 0 < n) :
    ∃ T : (Fin n → V ≃ₗᵢ[ℝ] V) → H ≃ₗᵢ[ℝ] H,
      (∀ u v (x : V), dist (T u x) (T v x) = dist (diagonal hn u x) (diagonal hn v x)) ∧
      ∀ u (R : V ≃ₗᵢ[ℝ] V) (x : V), T ((fun _ ↦ R⁻¹) * u) x = T u (R x) := by
  let E := PiLp 2 (fun _ : Fin n ↦ V)
  obtain ⟨j⟩ := exists_isometry hi E
  choose T hT using fun u ↦ extend_finite (V := V) (j.comp (diagonal hn u))
  refine ⟨T, fun u v x ↦ ?_, fun u R x ↦ ?_⟩
  · rw [hT, hT]
    exact j.isometry.dist_eq (diagonal hn u x) (diagonal hn v x)
  · rw [hT, hT]
    rfl

end TopologyByExample.Banach.Oscillation
