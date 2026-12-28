/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchMatch
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Protecting a finite request in a branch group

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP CoverGames

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)} {k : Kind}

theorem finite_target {T : Set (Space B)} (h : k.target T) : T.Finite := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact finite_singleton _
  | omega => exact h
  | compact => exact compact_finite h

theorem map_target {T : Set (Space B)} (h : k.target T) (g : Space B → Space B) :
    k.target (g '' T) := by
  have hf := (finite_target h).image g
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := h
    exact ⟨g x, image_singleton⟩
  | omega => exact hf
  | compact => exact hf.isCompact

theorem test_letters {U : Set (Space B)} (hu : IsOpen U) (x : Space B) (hx : x ∈ U) :
    ∃ S : Set I, S.Countable ∧ box x (over S) ⊆ U := by
  obtain ⟨K, hk, hs⟩ := isOpen_iff.mp hu _ hx
  let S := ⋃ t ∈ K, range t.2
  have hS : K ⊆ over S := fun t ht j ↦ mem_biUnion ht (mem_range_self j)
  exact ⟨S, hk.biUnion (fun _ _ ↦ countable_range _), fun y h ↦ hs (Agree.mono h hS)⟩

theorem aim (k : Kind) (U : Set (Set (Space B))) (T : Set (Space B)) :
    ∃ (V : Set (Space B)) (S : Set I), S.Countable ∧
      (Legal k U → V ∈ U) ∧
      (Legal k U → k.target T → ∀ x ∈ T, box x (over S) ⊆ V) := by
  by_cases hu : Legal k U
  · by_cases ht : k.target T
    · obtain ⟨V, hv, hs⟩ := hu.2.2.2 T ht
      choose! A ha hr using fun x hx ↦ test_letters (hu.2.1 _ hv) x (hs (show x ∈ T from hx))
      refine ⟨V, ⋃ x ∈ T, A x, (finite_target ht).countable.biUnion ha,
        fun _ ↦ hv, fun _ _ x hx y hy ↦ hr x hx ?_⟩
      exact Agree.mono hy (over_mono (subset_biUnion_of_mem hx))
    obtain ⟨V, hv⟩ := hu.1
    exact ⟨V, ∅, countable_empty, fun _ ↦ hv, fun _ h ↦ (ht h).elim⟩
  exact ⟨∅, ∅, countable_empty, fun h ↦ (hu h).elim, fun h ↦ (hu h).elim⟩

end TopologyByExample.ThinBranch
