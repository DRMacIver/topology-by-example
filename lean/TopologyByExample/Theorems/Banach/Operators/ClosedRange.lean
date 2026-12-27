/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.TransposeSurjection
import Mathlib.Analysis.Normed.Operator.Banach

/-!
# The Banach closed range theorem

An operator between real Banach spaces has closed range exactly when
its transpose does. Restrict the codomain to the closure of the range.
This preserves the range of the transpose by Hahn–Banach and makes
the transpose injective. The conclusion then follows from the open
mapping theorem and the transpose criterion for surjectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology Metric

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {T : E →L[ℝ] F}

/-- Among maps with dense range from a Banach space, closed range of
the transpose suffices for surjectivity. -/
theorem surjective_of_denseRange_of_isClosed_range_transpose [CompleteSpace E]
    (hd : DenseRange T) (h : IsClosed (range (transpose T))) : Surjective T := by
  obtain ⟨C, hC⟩ := (transpose T).antilipschitz_of_injective_of_isClosed_range
    (denseRange_iff_injective_transpose.mp hd) h
  exact surjective_of_isEmbedding_transpose (hC.isEmbedding (transpose T).continuous)

/-- Dense-range form of the closed range theorem. -/
theorem surjective_iff_isClosed_range_transpose [CompleteSpace E] [CompleteSpace F]
    (hd : DenseRange T) : Surjective T ↔ IsClosed (range (transpose T)) :=
  ⟨fun h ↦ (isClosedEmbedding_transpose_of_surjective h).isClosed_range,
    surjective_of_denseRange_of_isClosed_range_transpose hd⟩

/-- The **closed range theorem** for bounded operators on real Banach spaces. -/
theorem isClosed_range_iff_transpose [CompleteSpace E] [CompleteSpace F] :
    IsClosed (range T) ↔ IsClosed (range (transpose T)) := by
  let A := T.range.topologicalClosure
  let q := T.codRestrict A fun x ↦ T.range.le_topologicalClosure ⟨x, rfl⟩
  have hd : DenseRange q := by
    intro y
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨_, ⟨x, rfl⟩, h⟩ := Metric.mem_closure_iff.mp
      (show (y : F) ∈ closure (range T) from y.property) ε hε
    exact ⟨q x, mem_range_self x, h⟩
  have ht : range (transpose T) = range (transpose q) := by
    apply Subset.antisymm
    · rintro _ ⟨f, rfl⟩
      exact ⟨transpose A.subtypeL f, rfl⟩
    rintro _ ⟨g, rfl⟩
    obtain ⟨f, rfl⟩ := surjective_transpose_of_isEmbedding (T := A.subtypeL)
      IsEmbedding.subtypeVal g
    exact ⟨f, rfl⟩
  rw [ht, ← surjective_iff_isClosed_range_transpose hd]
  constructor
  · intro hc y
    obtain ⟨x, hx⟩ := hc.closure_subset (show (y : F) ∈ closure (range T) from y.property)
    exact ⟨x, Subtype.ext hx⟩
  intro hs
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  obtain ⟨x, hx⟩ := hs ⟨y, hy⟩
  exact ⟨x, congrArg Subtype.val hx⟩

end TopologyByExample.Banach
