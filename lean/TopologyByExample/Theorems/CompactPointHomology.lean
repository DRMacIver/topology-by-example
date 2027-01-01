/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointSupports
public import TopologyByExample.Theorems.HSpaceOneIntegral
import all TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Spaces.BouquetCore
import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import TopologyByExample.Theorems.SingularHomologyHurewicz
import Mathlib.Algebra.Group.Equiv.TypeTags

/-!
# Integral homology of H-spaces with compact point closures in dimension one

A nontrivial finitely generated fundamental group with partial lifts is
free, so first homology survives reduction modulo every prime. With the
multiplicity-two bound, this rules out all higher homology, even without
assuming finite generation in higher degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open CWComplexes CWComplexes.Hopf.Split

variable {X : Type*} [TopologicalSpace X]

/-- Nonzero first homology of a free fundamental group remains nonzero
over every prime field. -/
theorem LiftedGroups.first_mod [PathConnectedSpace X]
    [hf : FinitelyGeneratedFundamentalGroupSpace X] (hl : LiftedGroups X)
    (hn : ¬TrivialFirstHomologySpace X) {p : ℕ} (hp : p.Prime) :
    ¬Subsingleton (SingularHomology (ZMod p) X 1) := by
  intro hv
  let x := Classical.arbitrary X
  have := hf.out x
  have := hl.isFreeGroup_fundamental_of_fg x
  let G := FundamentalGroup X x
  let ι := IsFreeGroup.Generators G
  let u := IsFreeGroup.toFreeGroup G
  let e : SingularHomology ℤ X 1 ≃ₗ[ℤ] (ι →₀ ℤ) :=
    (AddEquiv.toMultiplicative.symm ((hurewiczH1 x).symm.trans
      (u.abelianizationCongr.trans (freeGroupAbelianizationEquiv ι)))).toIntLinearEquiv
  have : Nonempty ι := by
    by_contra! hempty
    exact hn ⟨⟨fun a b ↦ e.injective (Finsupp.ext fun i ↦ isEmptyElim i)⟩⟩
  let i := Classical.arbitrary ι
  obtain ⟨y, hy⟩ := PrimeCoefficients.divisible (n := 0) hp.ne_zero hv
    (e.symm (Finsupp.single i 1))
  change p • y = _ at hy
  have he := congrArg e hy
  rw [map_nsmul, e.apply_symm_apply] at he
  have hi := DFunLike.congr_fun he i
  rw [Finsupp.smul_apply, Finsupp.single_eq_same, nsmul_eq_mul] at hi
  exact hp.not_dvd_one (Int.natCast_dvd_natCast.mp ⟨_, by rw [Nat.cast_one, hi]⟩)

namespace CompactPointClosures

variable [DimAtMostOneSpace X] [PathPreconnectedSpace X] [AdmitsHSpaceStructure X]
  (hc : CompactPointClosures X) (hs : LocalHomotopy.SemiContractible X)

include hc hs

/-- A finitely generated total homology group under these hypotheses has no torsion. -/
theorem torsionFree_hSpace [hf : FinitelyGeneratedHomologySpace X] :
    TorsionFreeHomologySpace X :=
  hSpace_torsionFree_of_order_two hs hc.supports hf.fg

variable [FinitelyGeneratedFundamentalGroupSpace X] (hn : ¬TrivialFirstHomologySpace X)
include hn

/-- The nonzero first homology occupies the unique possible positive degree
over the rationals and every prime field. -/
theorem higher_hSpace (n : ℕ) : Subsingleton (SingularHomology ℤ X (n + 2)) := by
  have : Nonempty X := admitsHSpaceStructure_nonempty
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have hl := LiftedGroups.of_point_closures hc (LiftedGroups.contract hs)
  have hmod (k : ℕ) (p : ℕ) (hp : p.Prime) :
      Subsingleton (SingularHomology (ZMod p) X (k + 2)) := by
    have : Fact p.Prime := ⟨hp⟩
    exact (one_degree hs hc.supports (ZMod p) one_pos (hl.first_mod hn hp)).2 _
      (by omega) (by omega)
  have hq : ¬Subsingleton (SingularHomology ℚ X 1) :=
    fun h ↦ hn ⟨PrimeCoefficients.integral_vanish 0 h (hmod 0)⟩
  apply PrimeCoefficients.integral_vanish (n + 1) _ (hmod (n + 1))
  exact (one_degree hs hc.supports ℚ one_pos hq).2 _ (by omega) (by omega)

/-- Finite generation of the fundamental group and nonzero first homology
suffice for finite generation of total integral homology. -/
theorem fg_hSpace : FinitelyGeneratedHomologySpace X := by
  have : Nonempty X := admitsHSpaceStructure_nonempty
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  refine ⟨⟨2, fun n hn' ↦ ?_⟩, ?_⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn'
    rw [add_comm]
    exact hc.higher_hSpace hs hn k
  rintro (_ | _ | k)
  · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
  · exact PolishSpaces.fg_first_of_fg_pi
  · have := hc.higher_hSpace hs hn k
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩

end CompactPointClosures

end TopologyByExample
