/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveMAD
public import TopologyByExample.Theorems.OnePointTightness
public import TopologyByExample.Operators.ConsolidatedPart01

/-!
# A countably tight nonsequential compact KC space

The injective labelling gives a countable test for compactness of closures.
Hence the compactification has countable tightness even at infinity. No
sequence of old points converges to infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
namespace TopologyByExample.InjectiveMAD

/-- The one-point compactification of the injectively labelled space. -/
abbrev Compactification := OnePoint Space

theorem compactSpace : CompactSpace Compactification := inferInstance

theorem kcSpace : KCSpace Compactification :=
  kcSpace_onePoint_of_compactlyGeneratedSpace

theorem not_t2Space : ¬T2Space Compactification :=
  fun _ ↦ not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint

theorem countablyTightSpace : CountablyTightSpace Compactification := by
  have : CountablyTightSpace Space := CompactHausdorff.sequential_countablyTight
  exact countablyTightSpace_onePoint_iff.mpr compact_closure_of_countable

theorem not_sequentialSpace : ¬SequentialSpace Compactification :=
  not_sequentialSpace_onePoint_of_seqCompactSpace not_compactSpace

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Compactification := by
  intro h
  have : SequentiallyDiscreteSpace Space := by
    refine ⟨fun u x hu ↦ ?_⟩
    exact (h.eventually_eq_of_tendsto _ _
      ((OnePoint.continuous_coe.tendsto x).comp hu)).mono
      fun _ he ↦ OnePoint.coe_injective he
  have : Finite Space := SequentiallyDiscreteSpace.finite
  exact not_compactSpace inferInstance

end TopologyByExample.InjectiveMAD
