/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCollapse.Graph
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Topology of the slices of the closed graph

The slice with a given label consists of the points of its row
and the new term of the sequence. These slices supply disjoint
compact open neighbourhoods of the terms.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.SequenceGraph

variable {Y : Type*} (y : Y) {r : Y → ℕ}

theorem slice_eq (r : Y → ℕ) (i : ℕ) :
    slice y r i = insert (tip y r i) (node y r '' (r ⁻¹' {i})) := by
  ext a
  constructor
  · intro ha
    by_cases h : project y r a = y
    · exact .inl (Subtype.ext (Prod.ext h ha))
    refine .inr ⟨project y r a, ?_, off_edge y r h⟩
    exact coe_injective ((a.property.resolve_left h).symm.trans ha)
  rintro (rfl | ⟨a, ha, rfl⟩)
  · exact rfl
  exact congrArg ((↑) : ℕ → OnePoint ℕ) ha

theorem slice_countable (r : Y → ℕ) (i : ℕ) (hc : (r ⁻¹' {i}).Countable) :
    (slice y r i).Countable := by
  rw [slice_eq]
  exact (hc.image _).insert _

theorem slice_infinite (r : Y → ℕ) (i : ℕ) (hi : (r ⁻¹' {i}).Infinite) :
    (slice y r i).Infinite := by
  rw [slice_eq]
  exact (hi.image (node_injective y r).injOn).mono (subset_insert _ _)

theorem slice_disjoint (r : Y → ℕ) : Pairwise (Disjoint on slice y r) := fun _ _ h ↦
  disjoint_left.mpr fun a ha hb ↦ h (coe_injective ((show label y r a = _ from ha).symm.trans hb))

theorem outside (r : Y → ℕ) (i : ℕ) : apex y r ∉ slice y r i :=
  fun h ↦ coe_ne_infty _ (Eq.symm h)

variable {y} [TopologicalSpace Y]

/-- The graph need not be continuous at y. On any one slice the
neighbourhood test only uses a neighbourhood of y and a fixed label. -/
theorem converges_slice {i : ℕ} (h : Converges y (r ⁻¹' {i})) :
    Converges (tip y r i) (slice y r i) := by
  intro U hu
  rw [nhds_subtype_eq_comap] at hu
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hu
  obtain ⟨A, ha, B, hb, he⟩ := mem_nhds_prod_iff.mp hw
  rw [slice_eq]
  apply ((h _ ha).image (node y r)).subset
  rintro a ⟨hm, hn⟩
  rcases hm with rfl | ⟨p, hp, rfl⟩
  · exact (hn (mem_of_mem_nhds (by
      rw [nhds_subtype_eq_comap]
      exact mem_of_superset (preimage_mem_comap hw) hs))).elim
  refine ⟨p, ⟨hp, fun hm ↦ hn (hs (he ⟨hm, ?_⟩))⟩, rfl⟩
  change (↑(r p) : OnePoint ℕ) ∈ B
  rw [show r p = i from hp]
  exact mem_of_mem_nhds hb

theorem blocks (h : ∀ i, Converges y (r ⁻¹' {i})) :
    SequenceBlocks (apex y r) (tip y r) (slice y r) :=
  ⟨tends y r, slice_disjoint y r, open_slice y r, fun _ ↦ rfl, outside y r,
    fun i ↦ converges_slice (h i)⟩

/-- Points outside the exceptional fibre of the graph are isolated. -/
theorem isolated (r : Y → ℕ) (ho : ∀ a ≠ y, IsOpen ({a} : Set Y))
    {a : Source y r} (ha : project y r a ≠ y) : IsOpen {a} := by
  have he : project y r ⁻¹' {project y r a} = {a} := by
    ext b
    refine ⟨fun h ↦ injective_away y r ?_ ha h, ?_⟩
    · exact fun e ↦ ha ((show project y r b = project y r a from h).symm.trans e)
    exact fun h ↦ congrArg _ h
  rw [← he]
  exact (ho _ ha).preimage (continuous_project _ _)

end TopologyByExample.Alpha.SequenceGraph
