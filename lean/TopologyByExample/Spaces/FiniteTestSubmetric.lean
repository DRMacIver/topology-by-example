/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestObservations
public import TopologyByExample.Theorems.RegularDiagonalCriteria

/-!
# Submetrizability and regular diagonals of test spaces

A countable separating family gives a coarser metric topology by
recording its answers and the markers for the rows. For countable
column ranges this is necessary even for a regular Gδ diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

variable {D}

theorem CountableSeparator.submetrizable (h : D.CountableSeparator) :
    SubmetrizableSpace D.Space := by
  obtain ⟨L, hl, he⟩ := h
  have := hl.to_subtype
  let _ : TopologicalSpace (Set D.K) := ⊥
  let _ : TopologicalSpace (Option D.Row) := ⊥
  have : DiscreteTopology (Set D.K) := discreteTopology_bot _
  have : DiscreteTopology (Option D.Row) := discreteTopology_bot _
  let Z := (L → Set D.K) × (ℕ → Option D.Row)
  let f (x : D.Space) : Z := (fun i : L ↦ D.read i.val x, fun n ↦ D.mark n x)
  have hf : Continuous f := (continuous_pi fun i : L ↦ D.continuous_read i.val).prodMk
    (continuous_pi D.continuous_mark)
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let _ : TopologicalSpace D.Space := induced f inferInstance
  have h : IsEmbedding f := ⟨⟨rfl⟩, D.observe_injective he⟩
  exact h.metrizableSpace

theorem SmallColumns.submetric_iff (hc : D.SmallColumns) :
    SubmetrizableSpace D.Space ↔ D.CountableSeparator :=
  ⟨fun _ ↦ hc.separator RegularGDeltaDiagonal.of_submetrizable, fun h ↦ h.submetrizable⟩

theorem SmallColumns.regular_diagonal_iff (hc : D.SmallColumns) :
    RegularGDeltaDiagonal D.Space ↔ SubmetrizableSpace D.Space :=
  ⟨fun h ↦ (hc.separator h).submetrizable, fun _ ↦ RegularGDeltaDiagonal.of_submetrizable⟩

end TopologyByExample.FiniteTests.Data
