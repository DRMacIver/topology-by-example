/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Analysis.Real.Cardinality

/-!
# Isolated points in a first-countable compact space

The outer copy of the interval in its Alexandroff duplicate supplies a family of clopen
singletons indexed by the countable ordinals.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers

/-- The isolated copy of the interval in its Alexandroff duplicate supplies the markers. -/
theorem exists_markers : ∃ (D : Type) (_ : TopologicalSpace D),
    CompactSpace D ∧ T2Space D ∧ FirstCountableTopology D ∧
      ∃ m : OmegaOne → D, Function.Injective m ∧ ∀ a, IsClopen ({m a} : Set D) := by
  have hcard : #OmegaOne ≤ #unitInterval := by
    rw [mk_unitInterval]
    change #(ω₁ : Ordinal.{0}).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  obtain ⟨e : OmegaOne ↪ unitInterval⟩ := hcard
  refine ⟨AlexandroffDuplicate unitInterval, inferInstance, inferInstance, inferInstance,
    inferInstance, fun a ↦ AlexandroffDuplicate.outer (e a), ?_, ?_⟩
  · exact fun _ _ h ↦ e.injective (AlexandroffDuplicate.outer_inj.mp h)
  · exact fun a ↦ AlexandroffDuplicate.isClopen_singleton_outer (e a)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers
