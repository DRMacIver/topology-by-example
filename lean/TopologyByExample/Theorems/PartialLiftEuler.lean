/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLiftHomology
import TopologyByExample.Theorems.ArtinianDimensionRational
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.IntegralBettiAction
import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Tactic.TypeStar

/-!
# Euler characteristic of aspherical spaces with abelian locally free fundamental group

In an abelian group admitting partial lifts each pair belongs to a cyclic
subgroup. Thus the rational first homology of a path connected space with
such a group has dimension at most one, even without finite generation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes

/-- Two elements of an abelian group admitting partial lifts are powers of
a common element. -/
theorem PartialLifts.common_powers {G : Type*} [Group G] (h : PartialLifts G)
    (hc : ∀ a b : G, a * b = b * a) (a b : G) :
    ∃ c : G, ∃ m n : ℤ, c ^ m = a ∧ c ^ n = b := by
  let H := Subgroup.closure ({a, b} : Set G)
  have : Group.FG H := (Group.fg_iff_subgroup_fg H).mpr
    ((Subgroup.fg_iff H).mpr ⟨_, rfl, (Set.finite_singleton b).insert a⟩)
  have : IsMulCommutative H := isMulCommutative_iff.mpr fun u v ↦ Subtype.ext (hc u v)
  obtain ⟨c, hgen⟩ := (h.locallyCyclic_of_comm H).exists_zpow_surjective
  obtain ⟨m, hm⟩ := hgen ⟨a, Subgroup.subset_closure (Set.mem_insert _ _)⟩
  obtain ⟨n, hn⟩ := hgen ⟨b, Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)⟩
  exact ⟨c, m, n, congrArg Subtype.val hm, congrArg Subtype.val hn⟩

/-- Free fundamental groups admit partial lifts by the subgroup theorem. -/
theorem LiftedGroups.of_free {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) : LiftedGroups X := by
  intro x
  have := h x
  exact LocallyFree.partialLifts fun H _ ↦ inferInstance

namespace LiftedGroups

variable {X : Type*} [TopologicalSpace X] [ha : AbelianFundamentalGroupSpace X]

/-- Any nonzero rational first homology class spans the whole group. -/
theorem betti_one_of_abelian [PathConnectedSpace X] (hl : LiftedGroups X)
    [Nontrivial (SingularHomology ℚ X 1)] :
    Module.finrank ℚ (SingularHomology ℚ X 1) = 1 := by
  let x := Classical.arbitrary X
  let φ := (hurewiczH1 x).toMonoidHom.comp Group.Abelianization.of
  have onto : Function.Surjective φ :=
    (hurewiczH1 x).surjective.comp (Group.Abelianization.surjective_of _)
  let p (a : FundamentalGroup X x) := rationalizeHomology X 0 (φ a).toAdd
  have power (c : FundamentalGroup X x) (n : ℤ) : p (c ^ n) = (n : ℚ) • p c := by
    dsimp only [p]
    rw [map_zpow, toAdd_zpow, map_zsmul, Int.cast_smul_eq_zsmul]
  have rep (w : SingularHomology ℚ X 1) : ∃ a, ∃ r : ℚ, r • p a = w := by
    obtain ⟨k, hk, z, hz⟩ := exists_integral_multiple 0 w
    obtain ⟨a, ha⟩ := onto (Multiplicative.ofAdd z)
    refine ⟨a, (k : ℚ)⁻¹, ?_⟩
    dsimp only [p]
    rw [ha, toAdd_ofAdd, hz, ← Int.cast_smul_eq_zsmul ℚ,
      inv_smul_smul₀ (Int.cast_ne_zero.mpr hk.ne')]
  obtain ⟨v, hv⟩ := exists_ne (0 : SingularHomology ℚ X 1)
  obtain ⟨a, r, hr⟩ := rep v
  have hne : p a ≠ 0 := fun he ↦ hv (hr.symm.trans (by rw [he, smul_zero]))
  apply finrank_eq_one (p a) hne
  intro w
  obtain ⟨b, s, hs⟩ := rep w
  obtain ⟨c, m, n, hm, hn⟩ := (hl x).common_powers (ha.out x) a b
  have hm' : (m : ℚ) ≠ 0 := by
    intro he
    apply hne
    rw [← hm, power, he, zero_smul]
  refine ⟨s * n / m, ?_⟩
  rw [← hm, power, smul_smul, div_mul_cancel₀ _ hm', ← smul_smul, ← power, hn, hs]

/-- For an aspherical path connected space with abelian fundamental groups
and partial lifts, nonzero first homology forces Euler characteristic zero. -/
theorem euler_of_abelian [PathPreconnectedSpace X] [AsphericalSpace X] (hl : LiftedGroups X)
    (hne : ¬TrivialFirstHomologySpace X) : EulerCharacteristicZeroSpace X := by
  have : Nonempty X := by
    by_contra! hempty
    exact hne ⟨isEmpty_singularHomology_subsingleton ℤ 1⟩
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  have higher_rat (k : ℕ) : Subsingleton (SingularHomology ℚ X (k + 2)) :=
    singularHomology_rat_subsingleton_of_int _ (hl.higher k)
  have : Nontrivial (SingularHomology ℚ X 1) := by
    rcases subsingleton_or_nontrivial (SingularHomology ℚ X 1) with h | h
    · have : RationallyAcyclicSpace X := by
        refine ⟨inferInstance, ?_⟩
        rintro (_ | _ | k) hk
        · exact (Nat.not_succ_le_zero _ hk).elim
        · exact h
        · exact higher_rat k
      exact (hne hl.trivialFirstHomology_of_rationallyAcyclic).elim
    · exact h
  have h₁ := hl.betti_one_of_abelian
  refine ⟨2, ?_, ?_, ?_⟩
  · intro n hn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [add_comm]
    exact higher_rat k
  · rintro (_ | _ | k)
    · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
    · exact Module.finite_of_finrank_pos (by rw [h₁]; exact one_pos)
    · have := higher_rat k
      exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  · rw [Finset.sum_range_succ, Finset.sum_range_one,
      (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_self, h₁]
    norm_num

end LiftedGroups

end TopologyByExample
