/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactNumbers
public import TopologyByExample.Theorems.CompactTests

/-!
# The countable case of compact cofinality

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Set TopologicalSpace

namespace TopologyByExample.Cardinals

/-- Countable compact cofinality is hemicompactness. Even in the empty space
a cofinal family must supply an upper bound for the empty compact set. -/
theorem compactCofinality_eq_aleph0_iff {X : Type*} [TopologicalSpace X] :
    compactCofinality X = ℵ₀ ↔ CompactTests.Hemicompact X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_compactCofinality X),
    compactCofinality_le_iff le_rfl]
  constructor
  · rintro ⟨C, hc, hco, hm⟩
    obtain ⟨K, hK, _⟩ := hco ∅ isCompact_empty
    obtain ⟨f, rfl⟩ := (le_aleph0_iff_set_countable.mp hm).exists_eq_range ⟨K, hK⟩
    refine ⟨f, forall_mem_range.mp hc, fun A ha ↦ ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hco A ha
    exact ⟨n, hs⟩
  · intro h
    obtain ⟨f, hf, hco⟩ := h.out
    refine ⟨range f, forall_mem_range.mpr hf, ?_, le_aleph0_iff_set_countable.mpr
      (countable_range _)⟩
    intro A ha
    obtain ⟨n, hs⟩ := hco A ha
    exact ⟨_, mem_range_self n, hs⟩

end TopologyByExample.Cardinals
