/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Completeness invariance under uniform equivalence of function spaces

On metrizable spaces the Stone–Čech criterion detects complete metrizability.
Indeed, Čech completeness makes the image in a metric completion a Gδ set,
and the converse follows from the complete metric cover criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UniformCpCompleteMetrizability

open Topology TopologicalSpace TkachukCpVol4

private theorem cech_iff (X : Type) [TopologicalSpace X] [MetrizableSpace X] :
    IsCechComplete X ↔ IsCompletelyMetrizableSpace X := by
  constructor
  · intro h
    have : CechCompleteSpace X :=
      CechCompleteSpace.of_isGδ_range isEmbedding_stoneCechUnit h.2
    let := metrizableSpaceMetric X
    have he := UniformSpace.Completion.isDenseEmbedding_coe (α := X)
    have := (CechCompleteSpace.isGδ_range he).isCompletelyMetrizableSpace
    exact (Homeomorph.isCompletelyMetrizableSpace_iff he.isEmbedding.toHomeomorph).mpr this
  intro h
  have : CechCompleteSpace X := CechCompleteSpace.of_completelyMetrizable
  exact ⟨inferInstance, CechCompleteSpace.isGδ_range
    ⟨⟨isEmbedding_stoneCechUnit.isInducing, denseRange_stoneCechUnit⟩,
      isEmbedding_stoneCechUnit.injective⟩⟩

/-- Reversing a uniform equivalence gives the other direction of the Čech criterion. -/
theorem uniform_iff :
    RecentProgress2.MarciszewskiPelantUEquivPreservesCompleteMetrizability ↔
      UEquivMetrizablePreservesCechComplete := by
  constructor
  · intro h X Y _ _ tx ty mx my he
    rw [cech_iff, cech_iff]
    obtain ⟨e, hf, hg⟩ := he
    exact ⟨h X Y tx ty my ⟨e, hf, hg⟩, h Y X ty tx mx ⟨e.symm, hg, hf⟩⟩
  intro h X Y _ _ tx ty my he hx
  exact (cech_iff Y).mp ((h X Y tx ty inferInstance my he).mp ((cech_iff X).mpr hx))

end TopologyByExample.OpenProblems.Resolved.UniformCpCompleteMetrizability
