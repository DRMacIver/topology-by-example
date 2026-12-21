/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWComplexExclusionsBase
import all TopologyByExample.Theorems.Consolidated.CWFirstHomology
import Mathlib.Tactic.TypeStar

/-!
# Euler characteristic for spaces with the integral homology of a circle

In a degree with infinite cyclic integral homology, an integral generator
gives a rational basis. Clearing denominators of cycles gives spanning,
while clearing denominators of bounding chains gives independence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Infinite cyclic integral homology in a positive degree gives rational rank one. -/
theorem rational_rank_of_infinite_cyclic (n : ℕ)
    (i : SingularHomology ℤ X (n + 1) ≃ₗ[ℤ] ℤ) :
    Module.finrank ℚ (SingularHomology ℚ X (n + 1)) = 1 := by
  let e := (singularHomologySuccEquivConcrete ℤ X n).symm.trans i
  obtain ⟨v, hv⟩ := Submodule.Quotient.mk_surjective _ (e.symm 1)
  have hgen : e (Submodule.Quotient.mk v) = 1 := by rw [hv, e.apply_symm_apply]
  let u : concreteZSucc ℚ X n := ⟨castChainIntToRat (n + 1) v.val, by
    rw [LinearMap.mem_ker, concreteBoundary_castChainIntToRat, LinearMap.mem_ker.mp v.property,
      map_zero]⟩
  rw [(singularHomologySuccEquivConcrete ℚ X n).finrank_eq]
  refine finrank_eq_one (Submodule.Quotient.mk u) ?_ ?_
  · intro hz
    rw [← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff, Submodule.coe_zero,
      sub_zero] at hz
    obtain ⟨k, hk, hb⟩ := exists_pos_nsmul_mem_range_boundary_of_rat n v.val hz
    have he : k • (Submodule.Quotient.mk v : ConcreteHSucc ℤ X n) = 0 := by
      rw [← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff,
        Submodule.coe_zero, sub_zero]
      exact hb
    have h := congrArg e he
    rw [map_nsmul, hgen, nsmul_eq_mul, mul_one, map_zero] at h
    exact hk (Int.ofNat_eq_zero.mp h)
  intro y
  obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ y
  obtain ⟨k, hk, w, hw⟩ := CWFirstHomology.integral_multiple (n + 1) z.val
  have hcycle : w ∈ concreteZSucc ℤ X n := by
    apply LinearMap.mem_ker.mpr
    apply castChainIntToRat_injective n
    rw [← concreteBoundary_castChainIntToRat, hw, map_nsmul, LinearMap.mem_ker.mp z.property,
      smul_zero, map_zero]
  let a := e (Submodule.Quotient.mk ⟨w, hcycle⟩)
  have ha : a • Submodule.Quotient.mk v = (Submodule.Quotient.mk ⟨w, hcycle⟩ :
      ConcreteHSucc ℤ X n) := by
    apply e.injective
    rw [map_zsmul, hgen, smul_eq_mul, mul_one]
  rw [← Submodule.Quotient.mk_smul, concreteHSucc_mk_eq_iff] at ha
  obtain ⟨d, hd⟩ := ha
  change concreteBoundary ℤ X (n + 1) d = a • v.val - w at hd
  refine ⟨(a : ℚ) / k, ?_⟩
  apply smul_right_injective (ConcreteHSucc ℚ X n) ((Nat.cast_ne_zero (R := ℚ)).mpr hk)
  dsimp only
  rw [smul_smul, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hk), Int.cast_smul_eq_zsmul,
    Nat.cast_smul_eq_nsmul, ← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_smul,
    concreteHSucc_mk_eq_iff]
  refine ⟨castChainIntToRat (n + 2) d, ?_⟩
  rw [concreteBoundary_castChainIntToRat, hd, map_sub, map_zsmul, hw]
  rfl

/-- The rational Euler characteristic of a space with the integral homology of a
circle is zero. -/
theorem euler_of_circle_homology [PathConnectedSpace X]
    (h : Nonempty (SingularHomology ℤ X 1 ≃ₗ[ℤ] ℤ) ∧
      ∀ n, Subsingleton (SingularHomology ℤ X (n + 2))) : EulerCharacteristicZeroSpace X := by
  obtain ⟨⟨i⟩, hi⟩ := h
  have h₁ : Module.finrank ℚ (SingularHomology ℚ X 1) = 1 := rational_rank_of_infinite_cyclic 0 i
  let e := pathConnectedSingularHomologyZeroEquiv ℚ (X := X)
  have hv (n : ℕ) (hn : 2 ≤ n) : Subsingleton (SingularHomology ℚ X n) := by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    exact singularHomology_rat_subsingleton_of_int _ (hi m)
  refine ⟨2, hv, ?_, ?_⟩
  · rintro (_ | _ | n)
    · exact Module.Finite.equiv e.symm
    · exact Module.finite_of_finrank_pos (by rw [h₁]; exact one_pos)
    · have := hv (n + 2) (by omega)
      infer_instance
  · rw [Finset.sum_range_succ, Finset.sum_range_one, e.finrank_eq, h₁, Module.finrank_self]
    norm_num

end TopologyByExample.CWComplexes
