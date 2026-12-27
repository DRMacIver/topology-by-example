/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionFull

/-!
# Njåstad's α-topology and the restricted refinements

A subset is α-open when it lies in the interior of the closure
of its interior. This amounts to an open set minus a nowhere dense
set. Every permitted deletion produces an α-open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- Njåstad's condition on a set. -/
def AlphaOpen (A : Set X) : Prop :=
  A ⊆ interior (closure (interior A))

theorem patch {V E A : Set X} (hv : IsOpen V) (he : IsNowhereDense E)
    (hs : V \ E ⊆ A) : V ⊆ closure (interior A) := by
  intro x hx
  refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
  obtain ⟨y, ⟨hy, hyv⟩, hn⟩ := open_piece (hu.inter hv) ⟨_, hxu, hx⟩ he
  have h : V \ closure E ⊆ A := (sdiff_subset_sdiff_right subset_closure).trans hs
  exact ⟨y, hy, interior_maximal h (hv.sdiff isClosed_closure) ⟨hyv, hn⟩⟩

theorem alpha {A : Set X} (h : IsOpen (toBase (J := ideal X κ) ⁻¹' A)) : AlphaOpen A := by
  intro x hx
  obtain ⟨U, hu, hx, E, he, hs⟩ := isOpen_iff.mp h (toBase.symm x) hx
  exact interior_maximal (patch hu (mem_ideal.mp he).1 hs) hu hx

theorem trace {A U : Set X} (h : U ⊆ closure (interior A)) : IsNowhereDense (U \ A) := by
  have hn : IsNowhereDense (frontier (interior A)) := by
    rw [isClosed_frontier.isNowhereDense_iff, ← frontier_compl]
    exact interior_frontier isOpen_interior.isClosed_compl
  refine hn.mono ?_
  rw [isOpen_interior.frontier_eq]
  exact sdiff_subset_sdiff h interior_subset

theorem alpha_iff {A : Set X} :
    AlphaOpen A ↔ ∃ U N : Set X, IsOpen U ∧ IsNowhereDense N ∧ U \ N = A := by
  constructor
  · intro h
    let U := interior (closure (interior A))
    exact ⟨U, U \ A, isOpen_interior, trace interior_subset,
      sdiff_sdiff_right_self.trans (inter_eq_self_of_subset_right h)⟩
  rintro ⟨U, N, hu, hn, rfl⟩
  exact sdiff_subset.trans (interior_maximal (patch hu hn Subset.rfl) hu)

theorem full_iff (h : #X ≤ κ) {A : Set X} :
    IsOpen (toBase (J := ideal X κ) ⁻¹' A) ↔ AlphaOpen A := by
  refine ⟨alpha, fun ha ↦ ?_⟩
  obtain ⟨U, N, hu, hn, rfl⟩ := alpha_iff.mp ha
  exact isOpen_diff hu (full_mem h hn)

end TopologyByExample.ThinDeletion
