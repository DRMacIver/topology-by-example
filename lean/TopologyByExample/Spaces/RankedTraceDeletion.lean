/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceMotion

/-!
# The deletions of an analytic extension

Delete a finite union of images of entire closed sets.
This retains the specified topology on each Cantor copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X]

/-- A labelled embedding of the trace as a subset of the real line. -/
noncomputable def place (r : X ≃ Branch) (g : Motion) (x : X) : ℝ :=
  g.val (code (r x))

omit [TopologicalSpace X] in
theorem place_injective (r : X ≃ Branch) (g : Motion) : Injective (place r g) :=
  g.val.injective.comp (code_injective.comp r.injective)

omit [TopologicalSpace X] in
theorem place_range (r : X ≃ Branch) (g : Motion) : range (place r g) = g.copy :=
  r.surjective.range_comp (g.val ∘ code)

/-- Finite unions of images of closed sets under the analytic placements. -/
inductive Deleted (r : X ≃ Branch) : Set ℝ → Prop
  | empty : Deleted r ∅
  | image (g : Motion) (F : Set X) (h : IsClosed F) : Deleted r (place r g '' F)
  | union {A B : Set ℝ} : Deleted r A → Deleted r B → Deleted r (A ∪ B)

variable {r : X ≃ Branch} {E : Set ℝ}

theorem Deleted.nowhere (he : Deleted r E) : IsNowhereDense E := by
  induction he with
  | empty => exact isNowhereDense_empty
  | image g F h =>
    exact g.nowhere.mono ((image_subset_range _ _).trans (place_range r g).le)
  | union _ _ ha hb => exact ha.union hb

theorem Deleted.cover (he : Deleted r E) :
    ∃ G : Set Motion, G.Finite ∧ E ⊆ ⋃ g ∈ G, g.copy := by
  induction he with
  | empty => exact ⟨∅, finite_empty, empty_subset _⟩
  | image g F h =>
    refine ⟨{g}, finite_singleton _, ?_⟩
    rw [biUnion_singleton]
    exact (image_subset_range _ _).trans (place_range r g).le
  | union _ _ ha hb =>
    obtain ⟨A, hf, hs⟩ := ha
    obtain ⟨B, hg, ht⟩ := hb
    exact ⟨A ∪ B, hf.union hg, union_subset
      (hs.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl))
      (ht.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl))⟩

end TopologyByExample.RankedTrace
