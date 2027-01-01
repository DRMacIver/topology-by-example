/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Reflection
import all TopologyByExample.Theorems.Transversal.Reflection
import all TopologyByExample.Theorems.Transversal.FullCover
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The transversal dichotomies on binary sums and product factors

The summand containing a given point is an open neighbourhood of that
point. This gives a constant sequence of subspaces for each of the two
tests for convergence on countable sets. A factor of a product embeds
whenever the other factor is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Sum Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each transversal dichotomy passes to the second factor when the first is nonempty. -/
theorem transversalDichotomies_of_prod_right [Nonempty X] :
    (FullTransversalDichotomy (X × Y) → FullTransversalDichotomy Y) ∧
    (PartialTransversalDichotomy (X × Y) → PartialTransversalDichotomy Y) := by
  have he := isEmbedding_prodMkRight (Y := Y) (Classical.arbitrary X)
  exact ⟨fun h ↦ h.of_embedding he, fun h ↦ h.of_embedding he⟩

private theorem summands_cover :
    CoversConvergence (fun K : Set (X ⊕ Y) ↦ K = range inl ∨ K = range inr) := by
  rintro (x | y) D _ _
  · exact ⟨fun _ ↦ range inl,
      fun A _ ha ↦ ⟨0, ha _ (isOpen_range_inl.mem_nhds (mem_range_self x))⟩,
      fun _ ↦ ⟨mem_range_self x, Or.inl rfl⟩⟩
  exact ⟨fun _ ↦ range inr,
    fun A _ ha ↦ ⟨0, ha _ (isOpen_range_inr.mem_nhds (mem_range_self y))⟩,
    fun _ ↦ ⟨mem_range_self y, Or.inr rfl⟩⟩

/-- A disjoint sum satisfies the full transversal dichotomy exactly when
both summands do. -/
theorem full_sum_iff :
    FullTransversalDichotomy (X ⊕ Y) ↔ FullTransversalDichotomy X ∧ FullTransversalDichotomy Y := by
  refine ⟨fun h ↦ ⟨h.of_embedding IsEmbedding.inl, h.of_embedding IsEmbedding.inr⟩, ?_⟩
  rintro ⟨hx, hy⟩
  apply summands_cover.full.mpr
  rintro K (rfl | rfl)
  · exact (fullTransversalDichotomy_iff IsEmbedding.inl.toHomeomorph).mp hx
  exact (fullTransversalDichotomy_iff IsEmbedding.inr.toHomeomorph).mp hy

/-- A disjoint sum satisfies the partial transversal dichotomy exactly when
both summands do. -/
theorem partial_sum_iff :
    PartialTransversalDichotomy (X ⊕ Y) ↔
      PartialTransversalDichotomy X ∧ PartialTransversalDichotomy Y := by
  refine ⟨fun h ↦ ⟨h.of_embedding IsEmbedding.inl, h.of_embedding IsEmbedding.inr⟩, ?_⟩
  rintro ⟨hx, hy⟩
  apply summands_cover.partialDichotomy.mpr
  rintro K (rfl | rfl)
  · exact (partialTransversalDichotomy_iff IsEmbedding.inl.toHomeomorph).mp hx
  exact (partialTransversalDichotomy_iff IsEmbedding.inr.toHomeomorph).mp hy

end TopologyByExample.Alpha
