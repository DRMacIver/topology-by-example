/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointExamples
public import TopologyByExample.Spaces.IdealPointMeagre
public import TopologyByExample.Spaces.IdealPointGroup
public import TopologyByExample.Spaces.IdealPointShape
public import TopologyByExample.Theorems.SparseCubeCountability
public import TopologyByExample.Theorems.SparseCubeFiniteLevels
public import TopologyByExample.Theorems.SparseCubeLocal
public import TopologyByExample.Theorems.Refinements

/-!
# Pointwise function groups on the ranked ideal space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

open Cardinal Cardinals Sapirovskii

/-- The function group on the ranked ideal space. -/
abbrev Cp (Y : Type) [TopologicalSpace Y] := family.Functions Y

theorem domain_uncountable : Uncountable family.Domain := by
  constructor
  intro h
  exact aleph0_lt_continuum.not_ge (cardinality.symm.trans_le (mk_le_aleph0_iff.mpr h))

theorem domain_not_finite : ¬Finite family.Domain := by
  have := domain_uncountable
  exact not_finite_iff_infinite.mpr inferInstance

variable (Y : Type) [TopologicalSpace Y] [MetrizableSpace Y] [SecondCountableTopology Y]

omit [MetrizableSpace Y] in
theorem function_lindelof : LindelofSpace (Cp Y) :=
  family.lindelof_functions lindelof_bits Y

omit [MetrizableSpace Y] in
theorem function_ultra [ZeroDimensionalSpace Y] : UltraparacompactSpace (Cp Y) := by
  have := function_lindelof Y
  have : ZeroDimensionalSpace (Cp Y) := family.function_zero
  exact ultra_of_zero_lindelof

variable [Nontrivial Y]

omit [SecondCountableTopology Y] in
theorem function_not_d : ¬VanDouwenDSpace (Cp Y) :=
  fun h ↦ not_d_bits (family.of_functions h)

variable [AddGroup Y] [IsTopologicalAddGroup Y]

theorem function_sizes :
    #(Cp Y) = 𝔠 ∧ density (Cp Y) = 𝔠 ∧ weight (Cp Y) = 𝔠 :=
  (family.functionModel Y).sizes cardinality

theorem function_weight : WeightAtMostContinuum (Cp Y) :=
  ⟨(Cardinals.weight_le_iff aleph0_le_continuum).mp (function_sizes Y).2.2.le⟩

theorem function_local_pi (x : Cp Y) : localPiCharacter (Cp Y) x = 𝔠 :=
  (family.functionModel Y).local_pi cardinality x

omit [SecondCountableTopology Y] in
theorem function_meagre : IsMeagre (univ : Set (Cp Y)) :=
  family.function_meagre marks_injective tends

omit [SecondCountableTopology Y] in
theorem function_not_baire : ¬BaireSpace (Cp Y) := by
  intro h
  have : Nonempty (Cp Y) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  exact not_isMeagre_univ_of_baireSpace (function_meagre Y)

end Ranked

end TopologyByExample.IdealPoint
