/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Pairing
public import Mathlib.Analysis.InnerProductSpace.Dual

/-!
# Reflexivity of real Hilbert spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Banach

/-- Riesz representation gives reflexivity of every real Hilbert space. -/
theorem isReflexive_hilbert (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] : IsReflexive E := by
  have h : Function.Surjective (innerSL ℝ (E := E)) := (InnerProductSpace.toDual ℝ E).surjective
  refine isReflexive_of_pairing (innerSL ℝ) h ?_
  intro f
  obtain ⟨x, rfl⟩ := h f
  exact ⟨x, ContinuousLinearMap.ext fun _ ↦ real_inner_comm _ _⟩

end TopologyByExample.Banach
