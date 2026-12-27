/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionExtent
public import TopologyByExample.Spaces.OrdinalFunctionPiBase
import TopologyByExample.Theorems.CpCountability
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# The countability threshold

Metrizability and several separation and covering properties hold
exactly in the countable case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [MetrizableSpace G] [Nontrivial G]

theorem metrizable_iff : MetrizableSpace (Space α G) ↔ α = 0 := by
  constructor
  · intro h
    have hh := (pi_lower α G).trans ((piCharacter_le_character _).trans_eq
      (character_eq_aleph0_iff.mpr (inferInstance : FirstCountableTopology (Space α G))))
    exact le_antisymm (aleph_le_aleph.mp (hh.trans_eq aleph_zero.symm)) bot_le
  rintro rfl
  exact PointwiseFunctionSpace.metrizable countable_domain inferInstance

variable [SeparableSpace G]

theorem second_countable_iff : SecondCountableTopology (Space α G) ↔ α = 0 := by
  rw [← weight_eq_aleph0_iff, weight_eq, aleph_eq_aleph0]

theorem separable_iff : SeparableSpace (Space α G) ↔ α = 0 := by
  rw [← density_eq_aleph0_iff, density_eq, aleph_eq_aleph0]

theorem pi_countable_iff : CountablePiCharacter (Space α G) ↔ α = 0 := by
  rw [← piCharacter_eq_aleph0_iff, piCharacter_eq, aleph_eq_aleph0]

variable [Zero G]

omit [SeparableSpace G] in
theorem normal_iff : NormalSpace (Space α G) ↔ α = 0 := by
  refine ⟨fun h ↦ le_antisymm (le_of_not_gt fun hα ↦ not_normal G hα h)
    bot_le, fun h ↦ ?_⟩
  have := (metrizable_iff α G).mpr h
  exact inferInstance

omit [SeparableSpace G] in
theorem countablyParacompact_iff : CountablyParacompactSpace (Space α G) ↔ α = 0 := by
  refine ⟨fun h ↦ le_antisymm (le_of_not_gt fun hα ↦ not_countablyParacompact G hα h)
    bot_le, fun h ↦ ?_⟩
  have := (metrizable_iff α G).mpr h
  exact inferInstance

theorem realcompact_iff : RealcompactSpace (Space α G) ↔ α = 0 := by
  refine ⟨fun h ↦ le_antisymm (le_of_not_gt fun hα ↦ not_realcompact G hα h)
    bot_le, fun h ↦ ?_⟩
  have := (second_countable_iff α G).mpr h
  have := tychonoff α G
  exact realcompactSpace_of_lindelofSpace

end TopologyByExample.OrdinalFunction
