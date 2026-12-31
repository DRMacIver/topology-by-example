/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Boundary
public import TopologyByExample.Theorems.PL.Surface.Glue

/-!
# A vertex deletion in the boundary of a simplex

Deletion leaves the opposite facet. One stellar subdivision inserts the
deleted vertex in the interior of that facet and makes a cone on the link
while fixing its base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Finset

variable {V : Type*} [DecidableEq V] {s : Finset V} {v : V}

/-- A vertex deletion from a simplex boundary is the opposite facet. -/
theorem deletion_simplexBoundary (h : v ∈ s) :
    deletion (simplexBoundary s) v = Bistellar.simplex (s.erase v) := by
  refine SetLike.ext fun t ↦ ?_
  rw [mem_deletion, mem_simplexBoundary, Bistellar.mem_simplex, subset_erase]
  exact ⟨fun ht ↦ ⟨ht.1.1, ht.1.2.1, ht.2⟩, fun ht ↦
    ⟨⟨ht.1, ht.2.1, fun g ↦ ht.2.2 (g h)⟩, ht.2.2⟩⟩

/-- The closed star has the complementary form for a stellar move. -/
theorem cone_link_simplexBoundary (h : {v} ∈ simplexBoundary s) :
    cone (link (simplexBoundary s) {v}) v = Bistellar.region {v} (s.erase v) := by
  have hv := singleton_subset_iff.mp h.2.1
  rw [← closedStar_eq_cone_link h]
  refine SetLike.ext fun t ↦ ?_
  rw [mem_closedStar, mem_simplexBoundary, Bistellar.mem_region, singleton_union,
    insert_erase hv]
  exact ⟨fun ht ↦ ⟨ht.1, (insert_subset_iff.mp ht.2.2.1).2,
    fun g ↦ ht.2.2.2 (subset_insert_iff.mpr g)⟩, fun ht ↦
    ⟨ht.1, insert_nonempty _ _, insert_subset hv ht.2.1,
      fun g ↦ ht.2.2 (subset_insert_iff.mp g)⟩⟩

/-- The deletion is equivalent to the cone on its link relative to the link. -/
theorem simplexBoundary_bistellar (h : {v} ∈ simplexBoundary s) :
    Bistellar.Equivalent (link (simplexBoundary s) {v}) (deletion (simplexBoundary s) v)
      (cone (link (simplexBoundary s) {v}) v) := by
  have hv := singleton_subset_iff.mp h.2.1
  have hn : (s.erase v).Nonempty := by
    obtain ⟨i, hi, hiv⟩ := Finset.not_subset.mp h.2.2
    exact ⟨i, mem_erase.mpr ⟨mt mem_singleton.mpr hiv, hi⟩⟩
  have hc : Surface.ConeReplacement v (deletion (simplexBoundary s) v)
      (link (simplexBoundary s) {v}) := by
    rw [deletion_simplexBoundary hv]
    exact Surface.ConeReplacement.initial hn (notMem_erase _ _) (cone_link_simplexBoundary h)
  exact hc.relative (link_singleton_le_deletion _ _) (fun g ↦ g.2 (mem_singleton_self _))

end TopologyByExample.PL
