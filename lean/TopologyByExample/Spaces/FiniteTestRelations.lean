/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestProfile
public import TopologyByExample.Spaces.FiniteTestUncountable
public import TopologyByExample.Spaces.FiniteTestCompactOpen
public import TopologyByExample.Spaces.FiniteTestWidthConsequences

/-!
# Comparing the finite test criteria

The simultaneous finite prescriptions work for every open cover.
The countability of the test set is an exact metrizability criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set TopologicalSpace Cardinal Cardinals

variable (D : Data)

open Space

theorem covering_criteria :
    (UltraparacompactSpace D.Space ↔ D.Separates) ∧
    (ParacompactSpace D.Space ↔ D.Separates) ∧
    (CollectionwiseNormalSpace D.Space ↔ D.Separates) ∧
    (CollectionwiseHausdorffSpace D.Space ↔ D.Separates) := by
  have := D.t2
  have hn (h : D.Separates) : CollectionwiseNormalSpace D.Space := by
    have := D.paracompact_iff.mpr h
    exact collectionwiseNormalSpace_of_paracompactSpace
  refine ⟨⟨fun _ ↦ ?_, D.ultra_of_separates⟩, D.paracompact_iff, ⟨fun _ ↦ ?_, hn⟩,
    ⟨D.separates_of_cwh, fun h ↦ ?_⟩⟩
  · have := strong_of_ultra (X := D.Space)
    exact D.separates_of_para paracompact_of_strong
  · exact D.separates_of_cwh collectionwiseHausdorff_of_collectionwise
  have := hn h
  exact collectionwiseHausdorff_of_collectionwise

theorem normal_criteria :
    (NormalSpace D.Space ↔ ∀ A, D.LocalCut A) ∧
    (PseudonormalSpace D.Space ↔ ∀ A : Set D.Y, A.Countable → D.LocalCut A) :=
  ⟨D.normal_iff, D.pseudo_iff⟩

theorem submetric_criteria (h : D.SmallColumns) :
    (RegularGDeltaDiagonal D.Space ↔ D.CountableSeparator) ∧
    (SubmetrizableSpace D.Space ↔ D.CountableSeparator) :=
  ⟨h.regular_diagonal_iff.trans h.submetric_iff, h.submetric_iff⟩

variable [Nonempty D.Y]

theorem first_iff : FirstCountableTopology D.Space ↔ Countable D.I := by
  rw [← character_eq_aleph0_iff, D.character_eq, length, max_eq_left_iff, mk_le_aleph0_iff]

theorem metrizable_iff : MetrizableSpace D.Space ↔ Countable D.I :=
  ⟨fun _ ↦ D.first_iff.mp inferInstance, D.metrizable⟩

theorem tight_iff : CountablyTightSpace D.Space ↔ Countable D.I := by
  rw [← tightness_eq_aleph0_iff, D.tightness_eq, length, max_eq_left_iff, mk_le_aleph0_iff]

theorem not_compact_open [Nonempty D.I] (h : Countable D.I) :
    ¬ CompactOpenHomeoGroup D.Space :=
  fun e ↦ (D.compact_open.mp e).not_countable h

end TopologyByExample.FiniteTests.Data
