/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalBinomialCycles
import all TopologyByExample.Theorems.Consolidated.CWFirstHomology
import Mathlib.RingTheory.Localization.Module
import Mathlib.Data.Nat.Choose.Sum

/-!
# Binomial Betti numbers for aspherical spaces

Pass from independent integral cycles spanning up to a common multiplier
to a rational basis by clearing denominators. The binomial theorem gives
Euler characteristic zero for an infinite fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set

namespace TopologyByExample.AveragedCones

open CWComplexes CWComplexes.CyclicChains

private theorem rational_rank {V : Type*} [AddCommGroup V] [Module ℚ V]
    {S : Type} [Fintype S] (F : (S → ℤ) →ₗ[ℤ] V) (hi : Injective F)
    (hs : ∀ z : V, ∃ (k : ℕ) (a : S → ℤ), k ≠ 0 ∧ k • z = F a) :
    Module.Finite ℚ V ∧ Module.finrank ℚ V = Fintype.card S := by
  let b := Pi.basisFun ℤ S
  have li : LinearIndependent ℚ (F ∘ b) :=
    (LinearIndependent.iff_fractionRing ℤ ℚ).mp
      (b.linearIndependent.map' F (LinearMap.ker_eq_bot.mpr hi))
  have sp : ⊤ ≤ Submodule.span ℚ (range (F ∘ b)) := by
    intro z _
    obtain ⟨k, a, hk, ha⟩ := hs z
    apply (Submodule.smul_mem_iff_of_isUnit _
      (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero (R := ℚ) |>.mpr hk))).mp
    rw [Nat.cast_smul_eq_nsmul, ha, ← b.sum_repr a, map_sum]
    apply Submodule.sum_mem
    intro i _
    rw [map_smul, ← Int.cast_smul_eq_zsmul ℚ]
    exact Submodule.smul_mem _ _ (Submodule.subset_span (mem_range_self i))
  let B := Module.Basis.mk li sp
  exact ⟨Module.Finite.of_basis B, Module.finrank_eq_card_basis B⟩

variable {X : Type*} [TopologicalSpace X]

private theorem positive_rank {n r m : ℕ} (hm : m ≠ 0) (h : MultipleBasis X n r m) :
    Module.Finite ℚ (SingularHomology ℚ X (n + 1)) ∧
      Module.finrank ℚ (SingularHomology ℚ X (n + 1)) = r := by
  obtain ⟨S, _, hS, L, hL, hi, hs⟩ := h
  let C : (S → ℤ) →ₗ[ℤ] concreteZSucc ℚ X n :=
    ((castChainIntToRat (n + 1)).comp L).codRestrict
      ((concreteZSucc ℚ X n).restrictScalars ℤ) fun a ↦
        LinearMap.mem_ker.mpr (by rw [LinearMap.comp_apply, concreteBoundary_castChainIntToRat,
          hL, map_zero])
  let F := ((concreteBSucc ℚ X n).mkQ.restrictScalars ℤ).comp C
  have hinj : Injective F := by
    apply (injective_iff_map_eq_zero _).mpr
    intro a ha
    change (Submodule.Quotient.mk (C a) : ConcreteHSucc ℚ X n) = 0 at ha
    rw [← Submodule.Quotient.mk_zero, concreteHSucc_mk_eq_iff, ZeroMemClass.coe_zero,
      sub_zero] at ha
    obtain ⟨k, hk, hka⟩ := exists_pos_nsmul_mem_range_boundary_of_rat n (L a) ha
    have he : k • a = 0 := hi _ (by rw [map_nsmul]; exact hka)
    exact nsmul_right_injective hk (he.trans (smul_zero k).symm)
  have hspan (z : ConcreteHSucc ℚ X n) : ∃ (k : ℕ) (a : S → ℤ), k ≠ 0 ∧ k • z = F a := by
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ z
    obtain ⟨k, hk, v, hv⟩ := CWFirstHomology.integral_multiple (n + 1) w.val
    have hcycle : concreteBoundary ℤ X n v = 0 := by
      apply castChainIntToRat_injective n
      rw [← concreteBoundary_castChainIntToRat, hv, map_nsmul, LinearMap.mem_ker.mp w.property,
        smul_zero, map_zero]
    obtain ⟨a, b, hb⟩ := hs _ hcycle
    refine ⟨m * k, a, mul_ne_zero hm hk, ?_⟩
    change (m * k) • (Submodule.Quotient.mk w : ConcreteHSucc ℚ X n) = Submodule.Quotient.mk (C a)
    rw [← Submodule.Quotient.mk_smul, concreteHSucc_mk_eq_iff]
    refine ⟨castChainIntToRat (n + 2) b, ?_⟩
    rw [concreteBoundary_castChainIntToRat, hb, map_sub, map_nsmul, hv, ← mul_smul]
    rfl
  obtain ⟨hf, he⟩ := rational_rank F hinj hspan
  let e := singularHomologySuccEquivConcrete ℚ X n
  exact ⟨Module.Finite.equiv e.symm, e.finrank_eq.trans (he.trans hS)⟩

variable [PathConnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]
  [hf : FinitelyGeneratedFundamentalGroupSpace X]

/-- The Betti numbers of an aspherical space with finitely generated
abelian fundamental group form a row of Pascal's triangle. -/
theorem binomial_betti : ∃ r : ℕ, (r = 0 → FiniteFundamentalGroupSpace X) ∧
    ∀ n, Module.Finite ℚ (SingularHomology ℚ X n) ∧
      Module.finrank ℚ (SingularHomology ℚ X n) = r.choose n := by
  let x := Classical.arbitrary X
  have := hf.out x
  obtain ⟨r, m, hm, h0, -, h⟩ := binomial_cycles x
  refine ⟨r, ?_, ?_⟩
  · intro hr
    have := h0 hr
    exact ⟨fun y ↦ Finite.of_injective _
      (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y x).injective⟩
  rintro (_ | n)
  · let : Fintype (ZerothHomotopy X) := Fintype.ofFinite _
    refine ⟨Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X).symm, ?_⟩
    rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self,
      Nat.choose_zero_right]
    exact Fintype.card_eq_one_iff.mpr ⟨ZerothHomotopy.mk x, fun _ ↦ Subsingleton.elim _ _⟩
  exact positive_rank hm (h n)

omit [PathConnectedSpace X] in
/-- An aspherical path-connected space with infinite finitely generated
abelian fundamental group has Euler characteristic zero. -/
theorem euler_zero [PathPreconnectedSpace X] (hi : ¬ FiniteFundamentalGroupSpace X) :
    EulerCharacteristicZeroSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact (hi ⟨fun x ↦ isEmptyElim x⟩).elim
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨r, h0, hr⟩ := binomial_betti (X := X)
  have hn : r ≠ 0 := mt h0 hi
  refine ⟨r + 1, ?_, fun n ↦ (hr n).1, ?_⟩
  · intro n h
    have := (hr n).1
    exact (Module.finrank_zero_iff (R := ℚ)).mp ((hr n).2.trans (Nat.choose_eq_zero_of_lt h))
  simp_rw [fun n ↦ (hr n).2]
  simpa only [neg_add_cancel, zero_pow hn, one_pow, mul_one] using (add_pow (-1 : ℤ) 1 r).symm

end TopologyByExample.AveragedCones
