/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopf
import all TopologyByExample.Theorems.Consolidated.CWFirstHomology
import TopologyByExample.Theorems.TinyBundle041

/-!
# Euler characteristic of H-spaces with finitely generated total homology

Integral classes span rational homology after clearing denominators.
Apply the graded trace argument of `CWHopf` directly over the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Module

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- In positive degrees finite generation of integral homology implies
finite-dimensionality of rational homology. -/
theorem rational_finite_of_integral (n : ℕ) [Module.Finite ℤ (SingularHomology ℤ X (n + 1))] :
    Module.Finite ℚ (SingularHomology ℚ X (n + 1)) := by
  let C : concreteZSucc ℤ X n →ₗ[ℤ] concreteZSucc ℚ X n :=
    ((castChainIntToRat (n + 1)).comp (concreteZSucc ℤ X n).subtype).codRestrict
      ((concreteZSucc ℚ X n).restrictScalars ℤ) fun a ↦
        LinearMap.mem_ker.mpr (by rw [LinearMap.comp_apply, concreteBoundary_castChainIntToRat,
          Submodule.subtype_apply, LinearMap.mem_ker.mp a.property, map_zero])
  let f := ((concreteBSucc ℚ X n).mkQ.restrictScalars ℤ).comp C
  have h : concreteBSucc ℤ X n ≤ LinearMap.ker f := by
    rintro z ⟨a, ha⟩
    apply LinearMap.mem_ker.mpr
    change (Submodule.Quotient.mk (C z) : ConcreteHSucc ℚ X n) = 0
    rw [← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff, ZeroMemClass.coe_zero, sub_zero]
    refine ⟨castChainIntToRat (n + 2) a, ?_⟩
    rw [concreteBoundary_castChainIntToRat]
    exact congrArg (castChainIntToRat _) (congrArg Subtype.val ha)
  let F := (concreteBSucc ℤ X n).liftQ f h
  have : Module.Finite ℤ (ConcreteHSucc ℤ X n) :=
    Module.Finite.equiv (singularHomologySuccEquivConcrete ℤ X n)
  have fg : (Submodule.span ℚ (LinearMap.range F : Set (ConcreteHSucc ℚ X n))).FG :=
    (Submodule.fg_range F).span
  have he : Submodule.span ℚ (LinearMap.range F : Set (ConcreteHSucc ℚ X n)) = ⊤ := by
    apply eq_top_iff.mpr
    intro z _
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ z
    obtain ⟨k, hk, v, hv⟩ := CWFirstHomology.integral_multiple (n + 1) w.val
    have hcycle : concreteBoundary ℤ X n v = 0 := by
      apply castChainIntToRat_injective n
      rw [← concreteBoundary_castChainIntToRat, hv, map_nsmul, LinearMap.mem_ker.mp w.property,
        smul_zero, map_zero]
    apply (Submodule.smul_mem_iff_of_isUnit _
      (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero (R := ℚ) |>.mpr hk))).mp
    rw [Nat.cast_smul_eq_nsmul, ← Submodule.Quotient.mk_smul]
    apply Submodule.subset_span
    let a : concreteZSucc ℤ X n := ⟨v, LinearMap.mem_ker.mpr hcycle⟩
    refine ⟨Submodule.Quotient.mk a, ?_⟩
    exact congrArg Submodule.Quotient.mk (show C a = k • w from Subtype.ext hv)
  rw [he, ← Module.Finite.iff_fg] at fg
  have : Module.Finite ℚ (ConcreteHSucc ℚ X n) := Module.Finite.equiv Submodule.topEquiv
  exact Module.Finite.equiv (singularHomologySuccEquivConcrete ℚ X n).symm

/-- Finite generation of total integral homology gives a well-defined rational
Euler characteristic. -/
theorem hasEulerOver_of_fg [hf : FinitelyGeneratedHomologySpace X] :
    ∃ z, HasEulerOver ℚ X z := by
  obtain ⟨N, hN⟩ := hf.bounded
  have hv (n) (hn : N ≤ n) : Subsingleton (SingularHomology ℚ X n) := by
    have := hN n hn
    exact CWFirstHomology.rational_subsingleton_of_finite n
  refine ⟨partialEuler ℚ X N, ?_, (eventually_ge_atTop N).mono hv, ?_⟩
  · rintro (_ | n)
    · have := hf.fg 0
      have : Finite (ZerothHomotopy X) := (Module.finite_finsupp_self_iff.mp
        (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X))).resolve_left
          (not_subsingleton ℤ)
      exact Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X).symm
    have := hf.fg (n + 1)
    exact rational_finite_of_integral n
  apply (eventually_ge_atTop N).mono
  intro n hn
  symm
  apply Finset.sum_subset (Finset.range_mono (Nat.succ_le_succ hn))
  intro j hjh hj
  have := hv j (by rw [Finset.mem_range] at hj; omega)
  simp [Module.finrank_eq_zero_of_subsingleton]

open Hopf

/-- For a path connected H-space with a well-defined Euler characteristic
over a field, any positive-degree homology over that field forces the
Euler characteristic to vanish in the field. -/
theorem euler_in_field [PathConnectedSpace X] [hx : AdmitsHSpaceStructure X]
    (K : Type) [Field K] {z : ℤ} (hz : HasEulerOver K X z)
    (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology K X n)) : (z : K) = 0 := by
  let : Coefficients := ⟨K, inferInstance⟩
  obtain ⟨hX⟩ := hx.out
  let : HSpace X := hX
  obtain ⟨s⟩ := exists_split X
  obtain ⟨m, hm, hl, a, ha, hp, u, hua, hu⟩ := s.detect h
  refine s.euler ⟨m, hm, s.raise a, s.lower u, fun _ x hx _ ↦ ?_, fun _ x hx _ ↦ ?_,
    s.commutator hm hl ha hp hua hu⟩ hz
  · exact ⟨s.raise_mem ha hx, s.raise_fixed _ _⟩
  · obtain ⟨hd, hv⟩ := s.lower_mem hu hx
    exact ⟨hd, s.lower_fixed _ _, hv⟩

/-- A path connected H-space with finitely generated total homology and
nontrivial positive-degree rational homology has Euler characteristic zero. -/
theorem hSpace_fg_not_rational_eulerZero [PathPreconnectedSpace X]
    [h : AdmitsHSpaceStructure X] [FinitelyGeneratedHomologySpace X]
    (hn : ¬ RationallyAcyclicSpace X) : EulerCharacteristicZeroSpace X := by
  have : Nonempty X := admitsHSpaceStructure_nonempty
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨z, hz⟩ := hasEulerOver_of_fg (X := X)
  have hzero : (z : ℚ) = 0 := by
    apply euler_in_field ℚ hz
    by_contra! hzero
    exact hn ⟨inferInstance, hzero⟩
  have h0 : z = 0 := by exact_mod_cast hzero
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hz.value.and hz.bounded)
  exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, hz.finite, (hN N le_rfl).1.trans h0⟩

end TopologyByExample.CWComplexes
