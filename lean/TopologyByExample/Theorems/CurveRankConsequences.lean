/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankReduction
import TopologyByExample.Theorems.PartialLiftInvariance
import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.CurveRankCyclic
import TopologyByExample.Theorems.CompactCircleCriteria
import TopologyByExample.Theorems.CurveHomology
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier

/-!
# Homotopy and partial lifts from the circle tests

These consequences are invariant under the two steps of the comparison,
a bijection preserving convergent sequences in both directions and a homotopy
equivalence. The commutative case only needs one circle per nontrivial
path component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CurveRank.Reduction

open CWComplexes

variable {X : Type*} [TopologicalSpace X]

/-- Higher homotopy vanishes. -/
theorem aspherical (h : Reduction X) : AsphericalSpace X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  apply s.aspherical_iff.mpr
  apply (asphericalSpace_iff_of_homotopyEquiv e).mpr
  rcases ht with ⟨_, _⟩ | ⟨_, _⟩
  · exact MonotoneLight.aspherical
  · exact DispersionCompact.aspherical

/-- No fundamental group has torsion. -/
theorem torsionFreeFundamental (h : Reduction X) : TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  apply s.torsionFreeFundamental_iff.mpr
  apply (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).mpr
  rcases ht with ⟨_, _⟩ | ⟨_, _⟩
  · exact MonotoneLight.torsionFree
  · exact DispersionCompact.torsionFree

/-- Integral homology is torsion-free in all degrees. -/
theorem torsionFreeHomology (h : Reduction X) : TorsionFreeHomologySpace X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  apply s.torsionFree_iff.mpr
  apply (torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr
  rcases ht with ⟨_, _⟩ | ⟨_, _⟩
  · exact CurveHomology.torsionFree
  · exact CurveHomology.dispersion_torsionFree

/-- Finitely generated integral homology supplies partial lifts. -/
theorem lifts_of_homology [hf : FinitelyGeneratedHomologySpace X] (h : Reduction X) :
    LiftedGroups X :=
  h.lifts ℤ (hf.fg 1)

/-- A finite first Betti number suffices for partial lifts. -/
theorem lifts_of_euler [he : EulerCharacteristicZeroSpace X] (h : Reduction X) :
    LiftedGroups X := by
  obtain ⟨_, _, hf, _⟩ := he.out
  exact h.lifts ℚ (hf 1)

/-- Each abelian fundamental group is trivial or infinite cyclic, even
when first homology is infinitely generated. -/
theorem lifts_of_abelian [ha : AbelianFundamentalGroupSpace X] (h : Reduction X) :
    LiftedGroups X := by
  obtain ⟨Z, Y, _, _, s, e, ht, _, _⟩ := h
  have hab := (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp (s.abelian_iff.mp ha)
  have hy : LiftedGroups Y := by
    intro y
    by_cases hs : Subsingleton (FundamentalGroup Y y)
    · exact fun _ ↦ ⟨fun _ ↦ 1, fun _ _ ↦ hs.elim _ _, fun _ _ _ _ _ ↦ (one_mul _).symm⟩
    obtain ⟨i⟩ := (oneCircle_of_abelian ht y hs (hab.out y)).cyclic ht
    let j : FreeGroup Unit ≃* Multiplicative ℤ := FreeGroup.mulEquivIntOfUnique
    have : IsFreeGroup (FundamentalGroup Y y) := IsFreeGroup.ofMulEquiv (j.trans i.symm)
    exact LocallyFree.partialLifts fun _ _ ↦ inferInstance
  exact fun x ↦ PartialLifts.of_mulEquiv (s.fundamentalEquiv x) (hy.of_equiv e (s.e x))

end TopologyByExample.CurveRank.Reduction
