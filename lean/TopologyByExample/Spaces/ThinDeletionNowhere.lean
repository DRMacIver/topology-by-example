/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionDense

/-!
# The nowhere dense sets are unchanged

Both topologies yield the same test by open subsets, since
their nonempty open sets are cofinal under reverse inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem avoid_iff {N : Set X} : IsNowhereDense N ↔
    ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ Disjoint V N := by
  constructor
  · intro hn U hu hne
    exact ⟨U \ closure N, hu.sdiff isClosed_closure, open_piece hu hne hn, sdiff_subset,
      disjoint_left.mpr fun _ h hs ↦ h.2 (subset_closure hs)⟩
  intro h
  rw [IsNowhereDense]
  by_contra hn
  obtain ⟨V, hv, ⟨x, hx⟩, hs, hd⟩ := h _ isOpen_interior (ne_empty_iff_nonempty.mp hn)
  obtain ⟨_, hy, hy'⟩ := mem_closure_iff.mp (interior_subset (hs hx)) V hv hx
  exact disjoint_left.mp hd hy hy'

theorem nowhere_iff {N : Set X} :
    IsNowhereDense (toBase (J := ideal X κ) ⁻¹' N) ↔ IsNowhereDense N := by
  rw [avoid_iff, avoid_iff]
  constructor
  · intro h U hu hne
    let p : Space X κ ≃ X := toBase
    obtain ⟨W, hw, hn, hs, hd⟩ := h (p ⁻¹' U) (hu.preimage continuous_toBase)
      (hne.preimage p.surjective)
    obtain ⟨V, hv, hnv, hsub⟩ := inside hw hn
    refine ⟨V, hv, hnv, fun y hy ↦ hs (hsub (a := p.symm y) hy),
      disjoint_left.mpr fun y hy hn ↦ ?_⟩
    exact disjoint_left.mp hd (hsub (a := p.symm y) hy) hn
  intro h U hu hne
  obtain ⟨V, hv, hn, hs⟩ := inside hu hne
  obtain ⟨W, hw, hnw, hsub, hd⟩ := h V hv hn
  exact ⟨_, hw.preimage continuous_toBase, hnw.preimage toBase.surjective,
    (preimage_mono hsub).trans hs, disjoint_left.mpr fun _ hx hy ↦ disjoint_left.mp hd hx hy⟩

end TopologyByExample.ThinDeletion
