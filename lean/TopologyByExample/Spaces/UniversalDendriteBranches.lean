/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PunctureComponents
public import TopologyByExample.Spaces.UniversalDendriteFiniteBranches
public import TopologyByExample.Theorems.SplitInverseSequenceDensity
public import TopologyByExample.Spaces.UniversalDendriteInfiniteBranches

/-!
# The exact branch set of the universal dendrite

The retained ports are precisely the branch points; each has infinitely many components.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory SequentialInverseLimit

/-- Every point other than a retained port has at most two complementary components. -/
theorem nonport_atMostTwo {c : Space} (hc : c ∉ retainedPorts) :
    AtMostTwoPunctureComponents c := by
  apply atMostTwo_of_dense_union c (fun n ↦ range (retained n))
    (monotone_retainedStage_range (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion)
    (dense_retainedStage_union (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion)
  intro n
  by_cases hn : c ∈ range (retained n)
  · obtain ⟨q, rfl⟩ := hn
    have hq : q ∉ range (stage n).port := by
      rintro ⟨i, rfl⟩
      exact hc (mem_iUnion.mpr ⟨n, mem_range_self i⟩)
    exact (stage_nonport_atMostTwo n q hq).trace_image (retained n) (injective_retained n)
  · exact traceAtMostTwo_of_preconnected (isPreconnected_range (retained n).continuous) hn

/-- Retained ports are exactly the points with infinitely many complementary components. -/
theorem infinite_components_iff_retainedPort (c : Space) :
    Infinite (ConnectedComponents ({c}ᶜ : Set Space)) ↔ c ∈ retainedPorts := by
  constructor
  · intro hi
    by_contra hc
    exact hi.not_finite (nonport_atMostTwo hc).finite
  · intro hc
    obtain ⟨k, i, rfl⟩ := mem_iUnion.mp hc
    exact infinite_components_at_port k i

/-- Retained ports are exactly the points with more than two complementary components. -/
theorem branch_iff_retainedPort (c : Space) :
    ¬AtMostTwoPunctureComponents c ↔ c ∈ retainedPorts := by
  constructor
  · intro hc
    by_contra hp
    exact hc (nonport_atMostTwo hp)
  · intro hp htwo
    exact ((infinite_components_iff_retainedPort c).mpr hp).not_finite htwo.finite

end TopologyByExample.UniversalDendriteConstruction
