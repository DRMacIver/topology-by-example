/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointSubgroups
public import TopologyByExample.Theorems.CountableSubgroupHomology
public import TopologyByExample.Theorems.ArtinianDimensionEuler

/-!
# Finite generation under compactness of point closures

Apply the countable subgroup criteria to the charts tested on a countable
family of squares. Finite generation does not require an ambient locally
finite refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes.SemilocallySimple

variable {X : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]
  (h : SemilocallySimple X)
  (hc : (MetaLindelofSpace X ∧ CompactPointClosures X) ∨ LocallyRelativelyCompactSpace X)

include h hc

/-- Trivial first homology forces every fundamental group to be trivial. -/
theorem trivial_of_compactPoints [TrivialFirstHomologySpace X] (x : X) :
    Subsingleton (FundamentalGroup X x) :=
  trivial_pi1_of_free_countable_subgroups
    (fun y H _ ↦ isFreeGroup_countable_subgroup_of_compactPoints hc h y H) x

/-- In particular, trivial first homology forces finiteness. -/
theorem finite_of_compactPoints [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := h.trivial_of_compactPoints hc x
  infer_instance

/-- Finitely generated homology forces finitely generated fundamental groups. -/
theorem fg_of_compactPoints_homology [hf : FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have := hf.fg 1
  exact ⟨fg_pi1_of_free_countable_subgroups
    fun y H _ ↦ isFreeGroup_countable_subgroup_of_compactPoints hc h y H⟩

/-- Zero Euler characteristic supplies a finite first Betti number. -/
theorem fg_of_compactPoints_euler [he : EulerCharacteristicZeroSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  obtain ⟨_, _, hf, _⟩ := he.out
  have := hf 1
  exact ⟨fg_pi1_of_free_countable_subgroups_of_finite_betti
    fun y H _ ↦ isFreeGroup_countable_subgroup_of_compactPoints hc h y H⟩

/-- Commutativity alone suffices under the local and covering hypotheses. -/
theorem fg_of_compactPoints_abelian [AbelianFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X :=
  ⟨fg_pi1_of_free_countable_subgroups_of_abelian
    fun y H _ ↦ isFreeGroup_countable_subgroup_of_compactPoints hc h y H⟩

end TopologyByExample.CWComplexes.SemilocallySimple
