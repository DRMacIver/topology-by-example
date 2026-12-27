/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.PlanarRetractCriteria
public import TopologyByExample.Theorems.CurveGroups
import TopologyByExample.Theorems.PeanoRecognitionLocal
import TopologyByExample.Theorems.SparseTwin007

/-!
# Counting complementary domains by the size of homology

For a locally connected compact plane set the fundamental groups are
countable exactly when the complement has finitely many components.
If the set is connected this also characterises countability of first
homology with integral or rational coefficients. These criteria apply
whether or not the set has interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {K : Set ℂ} (hk : IsCompact K) [LocallyConnectedSpace K]

include hk

/-- Finite generation at every base point is equivalent to having only
finitely many complementary domains. -/
theorem fg_fundamentalGroup_iff_finite_connectedComponents_compl :
    FinitelyGeneratedFundamentalGroupSpace K ↔ Finite (ConnectedComponents ↥(Kᶜ)) := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyPathConnectedSpace K := LocallyConnectedPaths.locallyPathConnectedSpace
  exact ⟨fun h ↦ (hasLocalArguments_of_fg_fundamentalGroup h).finite_connectedComponents_compl hk,
    fun h ↦ PolishSpaces.fg_of_compact_semiSimple
      ((semiSimple_iff_finite_connectedComponents_compl hk).mpr h)⟩

/-- In this situation countability already implies finite generation. -/
theorem countable_fundamentalGroup_iff_finite_connectedComponents_compl :
    (∀ x : K, Countable (FundamentalGroup K x)) ↔ Finite (ConnectedComponents ↥(Kᶜ)) := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyPathConnectedSpace K := LocallyConnectedPaths.locallyPathConnectedSpace
  refine ⟨fun h ↦ HasLocalArguments.finite_connectedComponents_compl ?_ hk,
    fun h ↦ ((fg_fundamentalGroup_iff_finite_connectedComponents_compl hk).mpr h).countable⟩
  by_contra hn
  obtain ⟨x, hx⟩ := exists_uncountable_fundamentalGroup_of_not_hasLocalArguments hn
  exact hx.not_countable (h x)

variable [ConnectedSpace K]

/-- For connected sets, a single fundamental group detects the number
of complementary domains being finite. -/
theorem countable_fundamentalGroup_iff_finite_compl (x : K) :
    Countable (FundamentalGroup K x) ↔ Finite (ConnectedComponents ↥(Kᶜ)) := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyPathConnectedSpace K := LocallyConnectedPaths.locallyPathConnectedSpace
  have : PathConnectedSpace K := .of_locallyPathConnectedSpace
  rw [← countable_fundamentalGroup_iff_finite_connectedComponents_compl hk]
  exact ⟨fun _ y ↦
    (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x y).surjective.countable,
    fun h ↦ h x⟩

/-- Countability of rational first homology detects finiteness of
the complementary domains. -/
theorem countable_rat_firstHomology_iff_finite_compl :
    Countable (SingularHomology ℚ K 1) ↔ Finite (ConnectedComponents ↥(Kᶜ)) := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyPathConnectedSpace K := LocallyConnectedPaths.locallyPathConnectedSpace
  have : PathConnectedSpace K := .of_locallyPathConnectedSpace
  constructor
  · intro h
    refine HasLocalArguments.finite_connectedComponents_compl ?_ hk
    by_contra hn
    exact (uncountable_rat_firstHomology_of_not_hasLocalArguments hn).not_countable h
  · intro h
    obtain ⟨x⟩ := (inferInstance : Nonempty K)
    have := (countable_fundamentalGroup_iff_finite_compl hk x).mpr h
    have := countable_firstHomology_of_countable_fundamentalGroup x
    exact countable_rat_homology_of_integral 0

/-- Countability of integral first homology gives the same test. -/
theorem countable_firstHomology_iff_finite_compl :
    Countable (SingularHomology ℤ K 1) ↔ Finite (ConnectedComponents ↥(Kᶜ)) := by
  have := isCompact_iff_compactSpace.mp hk
  have : LocallyPathConnectedSpace K := LocallyConnectedPaths.locallyPathConnectedSpace
  have : PathConnectedSpace K := .of_locallyPathConnectedSpace
  constructor
  · intro h
    exact (countable_rat_firstHomology_iff_finite_compl hk).mp
      (countable_rat_homology_of_integral 0)
  · intro h
    obtain ⟨x⟩ := (inferInstance : Nonempty K)
    have := (countable_fundamentalGroup_iff_finite_compl hk x).mpr h
    exact countable_firstHomology_of_countable_fundamentalGroup x

end TopologyByExample
