/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinFinite
public import TopologyByExample.Spaces.LeptinColumns
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Single-choice moves protecting finite requests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open CoverGames

variable {I J : Type} [Finite J] {k : Kind}

theorem target_finite {T : Set (Power I J)} (h : k.target T) : T.Finite := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact finite_singleton _
  | omega => exact h
  | compact => exact compact_finite h

theorem target_map {T : Set (Power I J)} (h : k.target T) (g : Power I J → Power I J) :
    k.target (g '' T) := by
  have hf := (target_finite h).image g
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact ⟨g x, image_singleton⟩
  | omega => exact hf
  | compact => exact hf.isCompact

/-- A legal response can cover any target with room to change
arbitrarily many columns outside a countable set. -/
theorem aim (k : Kind) (U : Set (Set (Power I J))) (T : Set (Power I J)) :
    ∃ (V : Set (Power I J)) (L : Set I), L.Countable ∧
      (Legal k U → V ∈ U) ∧
      (Legal k U → k.target T → ∀ x ∈ T, ∀ y, Match L x y → y ∈ V) := by
  by_cases hu : Legal k U
  · by_cases ht : k.target T
    · obtain ⟨V, hv, hs⟩ := hu.2.2.2 T ht
      choose! R A ha hr using fun x hx ↦ small ((hu.2.1 _ hv).mem_nhds (hs (show x ∈ T from hx)))
      refine ⟨V, ⋃ x ∈ T, A x, (target_finite ht).countable.biUnion ha,
        fun _ ↦ hv, fun _ _ x hx y hy ↦ hr x hx ?_⟩
      exact fun j _ ↦ (hy j).mono (subset_biUnion_of_mem hx)
    obtain ⟨V, hv⟩ := hu.1
    exact ⟨V, ∅, countable_empty, fun _ ↦ hv, fun _ h ↦ (ht h).elim⟩
  exact ⟨∅, ∅, countable_empty, fun h ↦ (hu h).elim, fun h ↦ (hu h).elim⟩

/-- Number all finite requests over any given countable set of columns. -/
theorem requests (A : Set I) :
    ∃ t : ℕ → Set (Power I J), A.Countable →
      ∀ T, T.Finite → T ⊆ onColumns J A → ∃ l, t l = T := by
  by_cases ha : A.Countable
  · obtain ⟨t, ht⟩ := countable_iff_exists_subset_range.mp
      (countable_ofPred_finite_subset (columns_countable (J := J) ha))
    exact ⟨t, fun _ T hf hs ↦ ht ⟨hf, hs⟩⟩
  exact ⟨fun _ ↦ ∅, fun h ↦ (ha h).elim⟩

end TopologyByExample.Leptin
