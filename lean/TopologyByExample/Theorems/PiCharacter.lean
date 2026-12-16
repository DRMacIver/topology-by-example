/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.PiBases

/-!
# Local π-bases and closed countable sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- A countable local π-base at a nonisolated point yields a countable nonclosed set. -/
theorem CountableSetsClosed.discreteTopology_of_countablePiCharacter
    {X : Type*} [TopologicalSpace X] [CountableSetsClosed X] [CountablePiCharacter X] :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  by_contra hx
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiCharacter.out x
  have he : ∀ V : B, ∃ y ∈ V.val, y ≠ x := by
    intro V
    by_contra! h
    obtain ⟨ho, y, hy⟩ := hb _ V.property
    have eq : V.val = {x} := Subset.antisymm
      (fun z hz ↦ mem_singleton_iff.mpr (h z hz)) (singleton_subset_iff.mpr (h y hy ▸ hy))
    exact hx (eq ▸ ho)
  choose f hf hn using he
  have := hc.to_subtype
  have ho := (CountableSetsClosed.out _ (countable_range f)).isOpen_compl
  obtain ⟨V, hV, hs⟩ := hr _ ho (fun ⟨i, hi⟩ ↦ hn i hi)
  exact hs (hf ⟨V, hV⟩) (mem_range_self _)

end TopologyByExample
