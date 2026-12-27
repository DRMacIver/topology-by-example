/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsExample

/-!
# Groups over the second uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace

theorem countable_rows {D : Type} [Countable D] (r : D → Set OmegaTwo) : Captures r := by
  intro F hF
  have hc := countable_iUnion hF
  obtain ⟨a, ha⟩ := OrdinalTail.above_countable OrdinalTail.long_second.not_short hc
  refine ⟨univ, countable_univ, _, hc, fun d _ ↦ subset_iUnion F d, fun d ↦ ?_⟩
  exact ⟨d, mem_univ _, a, fun i hi ↦ (and_iff_left (ha i hi)).symm⟩

/-- The single row of all ordinals below ω₂. -/
def single : Data OmegaTwo Unit where
  row _ := univ
  cofinal := by
    intro _ i
    obtain ⟨b, hb⟩ := OrdinalTail.above_countable OrdinalTail.long_second.not_short
      (countable_singleton i)
    exact ⟨b, hb _ rfl, mem_univ _⟩
  separate _ _ h := (h (Subsingleton.elim _ _)).elim
  captures := countable_rows _

end TopologyByExample.TaggedRows
