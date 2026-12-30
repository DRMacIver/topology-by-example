/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSubgroupLifts
public import TopologyByExample.Theorems.CountableSubgroupHomology
import Mathlib.Tactic.TypeStar

/-!
# Finitely generated fundamental groups in dimension one

The order bound on countable systems of loops gives freeness of
countable subgroups. This gives finite generation of the fundamental
groups from either commutativity or finite generation of homology.
Vanishing first homology forces triviality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]
  [CountablyParacompactSpace X] [MetaLindelofSpace X]

namespace CWComplexes.SemilocallySimple

/-- Each fundamental group is trivial, in particular finite, if first homology vanishes. -/
theorem finite_pi1 [TrivialFirstHomologySpace X] (hs : SemilocallySimple X) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := trivial_pi1_of_free_countable_subgroups
    (fun y H _ ↦ isFreeGroup_countable_subgroup_fundamental hs y H) x
  infer_instance

/-- Finitely generated total homology gives finitely generated fundamental groups. -/
theorem fg_pi1_of_homology [hf : FinitelyGeneratedHomologySpace X] (hs : SemilocallySimple X) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := hf.fg 1
  exact ⟨fg_pi1_of_free_countable_subgroups
    fun y H _ ↦ isFreeGroup_countable_subgroup_fundamental hs y H⟩

/-- Abelian fundamental groups are finitely generated. -/
theorem fg_pi1_of_abelian [AbelianFundamentalGroupSpace X] (hs : SemilocallySimple X) :
    FinitelyGeneratedFundamentalGroupSpace X :=
  ⟨fg_pi1_of_free_countable_subgroups_of_abelian
    fun y H _ ↦ isFreeGroup_countable_subgroup_fundamental hs y H⟩

end CWComplexes.SemilocallySimple

end TopologyByExample
