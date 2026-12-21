/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TripleSpace

/-!
# The closed copy and neighbourhoods in the incidence construction

The union of an open set of the original space and all incident edges
is open. The same holds for each individual marker with all incident edges.
All singletons are closed when this holds in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X]

theorem open_edge (a : Edge X) : IsOpen ({edge a} : Set (Space X)) := by
  apply Basic.isOpen
  simp [Basic, preimage, missed, hits]

theorem open_old (U : Set X) (h : IsOpen U) :
    IsOpen ((old '' U) ∪ edge '' {a : Edge X | a.x ∈ U}) := by
  apply Basic.isOpen
  constructor
  · simpa [preimage, mem_image] using h
  · simp [missed, hits, mem_image]

theorem open_left (p : Mark X) :
    IsOpen ({left p} ∪ edge '' {a : Edge X | a.p = p}) := by
  apply Basic.isOpen
  simp [Basic, preimage, missed, hits, mem_image]

theorem open_right (q : Set X) :
    IsOpen ({right q} ∪ edge '' {a : Edge X | a.q = q}) := by
  apply Basic.isOpen
  simp [Basic, preimage, missed, hits, mem_image]

/-- Outside the original copy each point is isolated from the other non-edge points. -/
theorem neighbourhood {z : Space X} (hz : z ∉ range old) :
    ∃ U : Set (Space X), IsOpen U ∧ z ∈ U ∧ U ⊆ {z} ∪ range edge := by
  cases z with
  | old x => exact (hz (mem_range_self x)).elim
  | left p =>
    exact ⟨_, open_left p, Or.inl rfl, union_subset_union_right _ (image_subset_range _ _)⟩
  | right q =>
    exact ⟨_, open_right q, Or.inl rfl, union_subset_union_right _ (image_subset_range _ _)⟩
  | edge a => exact ⟨_, open_edge a, rfl, subset_union_left⟩

theorem old_embedding : IsClosedEmbedding (old (X := X)) := by
  have hc : Continuous (old (X := X)) := by
    apply continuous_def.mpr
    intro s hs
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨u, hu, hxu, hus⟩ := basis hs hx
    exact Filter.mem_of_superset (hu.1.mem_nhds hxu) (preimage_mono hus)
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ Space.old.inj h⟩, ?_⟩
  · apply le_antisymm hc.le_induced
    intro U hU
    exact ⟨_, open_old U hU, by ext; simp [mem_image]⟩
  · rw [← isOpen_compl_iff]
    apply Basic.isOpen
    simp [Basic, preimage, missed, mem_range]

instance [T1Space X] : T1Space (Space X) where
  t1 z := by
    rw [← isOpen_compl_iff]
    apply Basic.isOpen
    cases z with
    | old x =>
      constructor
      · rw [show old ⁻¹' {old x}ᶜ = {x}ᶜ from by ext; simp]
        exact isClosed_singleton.isOpen_compl
      · simp [missed]
    | left p => simp [Basic, preimage, missed]
    | right q => simp [Basic, preimage, missed]
    | edge a =>
      constructor
      · simp [preimage]
      · exact (countable_singleton a).mono fun b hb ↦
          Space.edge.inj (not_not.mp hb.2)

end TopologyByExample.TripleSpace
