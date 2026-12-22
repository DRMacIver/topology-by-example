/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianDimension
public import TopologyByExample.Theorems.PartialLiftHomology
import TopologyByExample.Spaces.BouquetCore
import all TopologyByExample.Theorems.HomologyLocalization
import TopologyByExample.Theorems.ProjectionEuler
import Mathlib.Algebra.Group.Equiv.TypeTags
import Mathlib.LinearAlgebra.Finsupp.VectorSpace
import Mathlib.RingTheory.Localization.Module

/-!
# Vanishing Euler characteristic and free fundamental groups

A path connected aspherical space with free fundamental group and Euler
characteristic zero has first Betti number one. A free basis gives linearly
independent rational homology classes, so the fundamental group is cyclic.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- A free fundamental group is cyclic if the first Betti number is one. -/
theorem cyclic_of_free_of_betti_one [PathConnectedSpace X] (x : X)
    [IsFreeGroup (FundamentalGroup X x)]
    (h : Module.finrank ℚ (SingularHomology ℚ X 1) = 1) :
    IsCyclic (FundamentalGroup X x) := by
  let G := FundamentalGroup X x
  let ι := IsFreeGroup.Generators G
  let u := IsFreeGroup.toFreeGroup G
  let e := (hurewiczH1 x).symm.trans (u.abelianizationCongr.trans (freeGroupAbelianizationEquiv ι))
  let i : ConcreteHSucc ℤ X 0 ≃ₗ[ℤ] (ι →₀ ℤ) :=
    (singularHomologySuccEquivConcrete ℤ X 0).symm.trans
      (AddEquiv.toMultiplicative.symm e).toIntLinearEquiv
  let L := (castHomology X 0).comp i.symm.toLinearMap
  have := localization X 0
  have hinj : Function.Injective L := by
    intro a b hab
    obtain ⟨k, hk⟩ := (IsLocalizedModule.eq_iff_exists (Submonoid.pos ℤ) (castHomology X 0)).mp
      (show castHomology X 0 (i.symm a) = castHomology X 0 (i.symm b) from hab)
    rw [Submonoid.smul_def, Submonoid.smul_def] at hk
    have he := congrArg i hk
    rw [map_smul, map_smul, i.apply_symm_apply, i.apply_symm_apply] at he
    exact smul_right_injective _ (ne_of_gt (show 0 < (k : ℤ) from k.property)) he
  let b : Module.Basis ι ℤ (ι →₀ ℤ) := Finsupp.basisSingleOne
  have hi : LinearIndependent ℚ (L ∘ b) :=
    (LinearIndependent.iff_fractionRing ℤ ℚ).mp
      (b.linearIndependent.map' L (LinearMap.ker_eq_bot.mpr hinj))
  rw [(singularHomologySuccEquivConcrete ℚ X 0).finrank_eq] at h
  have := Module.finite_of_finrank_pos (by rw [h]; exact one_pos :
    0 < Module.finrank ℚ (ConcreteHSucc ℚ X 0))
  have : Finite ι := hi.finite
  let := Fintype.ofFinite ι
  exact u.isCyclic.mpr (FreeGroup.isCyclic_iff_subsingleton.mpr
    (Fintype.card_le_one_iff_subsingleton.mp (hi.fintype_card_le_finrank.trans h.le)))

/-- For a path connected aspherical space admitting partial lifts through a free group,
Euler characteristic zero forces first Betti number one. -/
theorem LiftedGroups.betti_one [PathConnectedSpace X] [AsphericalSpace X]
    [he : EulerCharacteristicZeroSpace X] (hl : LiftedGroups X) :
    Module.finrank ℚ (SingularHomology ℚ X 1) = 1 := by
  obtain ⟨_, _, hf, _⟩ := he.out
  have hχ : IndependentProjection.HasEuler X
      (1 - (Module.finrank ℚ (SingularHomology ℚ X 1) : ℤ)) := by
    refine ⟨2, ?_, hf, ?_⟩
    · intro n hn
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
      rw [add_comm]
      exact singularHomology_rat_subsingleton_of_int _ (hl.higher k)
    · rw [Finset.sum_range_succ, Finset.sum_range_one,
        (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_self]
      simp [sub_eq_add_neg]
  have h := hχ.unique (IndependentProjection.hasEuler_zero_iff.mpr he)
  omega

/-- A path connected aspherical space with Euler characteristic zero and free
fundamental groups has abelian fundamental groups. -/
theorem abelian_of_free_of_aspherical_euler [PathPreconnectedSpace X] [AsphericalSpace X]
    [EulerCharacteristicZeroSpace X] (hf : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have : Nonempty X := ⟨x⟩
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  have hl : LiftedGroups X := by
    intro y
    have := hf y
    exact LocallyFree.partialLifts fun H _ ↦ inferInstance
  have := hf x
  have := cyclic_of_free_of_betti_one x hl.betti_one
  exact fun a b ↦ mul_comm' a b

/-- Path connected aspherical Artinian spaces of covering dimension at most one
and Euler characteristic zero have abelian fundamental groups. -/
theorem ArtinianSpace.abelian_of_aspherical_euler [ArtinianSpace X] [DimAtMostOneSpace X]
    [PathPreconnectedSpace X] [AsphericalSpace X] [EulerCharacteristicZeroSpace X] :
    AbelianFundamentalGroupSpace X :=
  abelian_of_free_of_aspherical_euler ArtinianSpace.free_fundamentalGroup

end TopologyByExample
