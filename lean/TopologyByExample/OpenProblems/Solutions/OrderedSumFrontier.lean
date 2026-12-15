/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOperators2

/-!
# The ordered sum of the double arrow and a closed interval

Countable dense homogeneity fails on the interval summand. The compact
double arrow obstructs even submetrizability of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OrderedSumFrontier

open FrontierMined TopologicalSpace
open scoped unitInterval

/-- TBE-OP-10633. The two compact ordered summands account for the two obstructions. -/
theorem row10633 : Curated100Frontier10633 := by
  refine ⟨DoubleArrow ⊕ I, inferInstance, ?_, ?_, ?_⟩
  · obtain ⟨o, ho⟩ := DoubleArrow.completeOrderWitness
    exact CompactHausdorff.sum_linearlyOrderable_iff_of_compact.mpr
      ⟨⟨o.toLinearOrder, ho⟩, ⟨inferInstance, inferInstance⟩⟩
  · intro h
    exact PolishSpaces.unitInterval_not_countableDenseHomogeneous
      (PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.mp h).2
  intro h
  have := (Factors.sum_submetric_iff.mp h).1
  exact DoubleArrow.not_metrizableSpace
    metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace

/-- TBE-OP-9918. A non-submetrizable sum is in particular nonmetrizable. -/
theorem row9918 : Curated100Frontier9918 := by
  obtain ⟨X, t, ho, hc, hs⟩ := row10633
  exact ⟨X, t, ho, hc, fun _ ↦ hs SubmetrizableSpace.of_metrizableSpace⟩

end TopologyByExample.OpenProblems.Solutions.OrderedSumFrontier
