/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Shrinking and covers by closures

An indexed shrinking lets a selection by closures provide a genuine
subcover, with no increase in size and no separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X] [ShrinkingSpace X]

/-- In shrinking spaces small selections of closures give small subcovers. -/
theorem ClosureCover.subcover_of_shrinking {b : ClosureCoverSize} (h : ClosureCover b X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ s : Set ι, b.Small s ∧ univ ⊆ ⋃ i ∈ s, U i := by
  have he : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact subset_antisymm (subset_univ _) hc
  obtain ⟨W, hw, hcov⟩ := ShrinkingSpace.shrink (range U)
    (by rintro _ ⟨i, rfl⟩; exact ho i) he
  have he' (x : X) : ∃ i, x ∈ W (U i) := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hcov x
    exact ⟨i, hi⟩
  obtain ⟨s, hs, ht⟩ := h.elim (fun i ↦ W (U i))
    (fun i ↦ (hw _ (mem_range_self i)).1) he'
  refine ⟨s, hs, fun x _ ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := ht x
  exact mem_iUnion₂.mpr ⟨i, hi, (hw _ (mem_range_self i)).2 hxi⟩

/-- A shrinking quasi-H-closed space is compact. -/
theorem QuasiHClosedSpace.compact_of_shrinking (h : QuasiHClosedSpace X) : CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := ClosureCover.subcover_of_shrinking (b := .finite) h U ho hc
  have hf : s.Finite := hs
  exact ⟨hf.toFinset, by simpa only [hf.mem_toFinset] using ht⟩

/-- A shrinking almost Lindelöf space is Lindelöf. -/
theorem AlmostLindelofSpace.lindelof_of_shrinking (h : AlmostLindelofSpace X) :
    LindelofSpace X :=
  ⟨isLindelof_of_countable_subcover fun U ho hc ↦
    ClosureCover.subcover_of_shrinking (b := .countable) h U ho hc⟩

end TopologyByExample
