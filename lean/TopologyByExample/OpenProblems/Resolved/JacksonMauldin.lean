/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Example
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242

/-!
# Nonanalyticity of a two-dimensional kernel in three-space

Apply the example to the analyticity question at dimension two.
The equivalence of the refinement and shrinking definitions of
covering dimension applies to both the manifold and its possible
separators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions

open TbeOp1242 JacksonMauldin

private theorem kernel_eq (X : Type) [TopologicalSpace X] :
    {x : X | ∃ C : Set X, IsCompact C ∧ CoveringDimLe 2 C ∧ ¬CoveringDimLe 1 C ∧
      (∀ S : Set X, IsClosed S → S ⊆ C → (2 ≤ 1 ∨ CoveringDimLe 0 S) →
        (2 = 1 → S = ∅) → IsConnected (C \ S)) ∧ x ∈ C} = kernel X := by
  ext x
  constructor
  · rintro ⟨C, hc, hu, hl, hn, hx⟩
    refine ⟨C, ⟨hc, coveringDimLe_shrink_of_coveringDimLe hu,
      fun h ↦ hl (coveringDimLe_of_coveringDimLe_shrink h), ?_⟩, hx⟩
    exact fun S hs hsc hd ↦ hn S hs hsc (Or.inr (coveringDimLe_of_coveringDimLe_shrink hd))
      (fun h ↦ (by decide : ¬(2 : ℕ) = 1) h |>.elim)
  · rintro ⟨C, h, hx⟩
    refine ⟨C, h.compact, coveringDimLe_of_coveringDimLe_shrink h.upper,
      fun hd ↦ h.lower (coveringDimLe_shrink_of_coveringDimLe hd), ?_, hx⟩
    intro S hs hsc hd _
    exact h.uncut S hs hsc (coveringDimLe_shrink_of_coveringDimLe
      (hd.resolve_left (by decide)))

/-- The literal analyticity question, TBE-OP-3665, fails in dimension two. -/
theorem tbeOp3665 : ¬RecentProgress2.JacksonMauldinCompactInR3KernelAnalytic := by
  intro h
  obtain ⟨X, hc, hu, hl, hn⟩ := exists_compact_nonanalytic
  have ha := h X 2 (by decide) hc (coveringDimLe_of_coveringDimLe_shrink hu)
    (fun hd ↦ hl (coveringDimLe_shrink_of_coveringDimLe hd))
  apply hn
  rw [← kernel_eq X]
  rcases ha with he | ⟨f, hf, hr⟩
  · exact he.symm ▸ analyticSet_empty
  · exact hr ▸ analyticSet_range_of_polishSpace hf

end TopologyByExample.OpenProblems.Solutions
