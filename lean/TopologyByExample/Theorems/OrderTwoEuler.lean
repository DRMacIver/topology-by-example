/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSubgroupHomology
public import TopologyByExample.Theorems.CountableSubgroupLifts
public import TopologyByExample.Theorems.ArtinianDimensionEuler
import Mathlib.Tactic.TypeStar

/-!
# Euler characteristic and fundamental groups in dimension one

Vanishing Euler characteristic includes finiteness of the first Betti
number. It therefore forces finite generation of fundamental groups
when their countable subgroups are free. Under partial lifting,
asphericity and path connectedness then yield abelian fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Asphericity and zero Euler characteristic force finitely generated
fundamental groups admitting partial lifts to be abelian. -/
theorem LiftedGroups.abelian_of_aspherical_euler [PathPreconnectedSpace X]
    [AsphericalSpace X] [EulerCharacteristicZeroSpace X]
    [hf : FinitelyGeneratedFundamentalGroupSpace X] (hl : LiftedGroups X) :
    AbelianFundamentalGroupSpace X := by
  apply abelian_of_free_of_aspherical_euler
  intro x
  have := hf.out x
  exact hl.isFreeGroup_fundamental_of_fg x

/-- In dimension at most one under the countable covering hypotheses,
zero Euler characteristic forces finite generation of fundamental groups. -/
theorem CWComplexes.SemilocallySimple.fg_pi1_of_euler [DimAtMostOneSpace X]
    [CountablyParacompactSpace X] [MetaLindelofSpace X] [he : EulerCharacteristicZeroSpace X]
    (hs : CWComplexes.SemilocallySimple X) : FinitelyGeneratedFundamentalGroupSpace X := by
  obtain ⟨_, _, h, _⟩ := he.out
  have := h 1
  exact ⟨fg_pi1_of_free_countable_subgroups_of_finite_betti
    fun y H _ ↦ isFreeGroup_countable_subgroup_fundamental hs y H⟩

end TopologyByExample
