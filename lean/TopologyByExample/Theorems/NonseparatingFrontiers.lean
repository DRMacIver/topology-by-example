/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Connected.Basic
import TauCetiPlane.Topology.Frontier
import Mathlib.Topology.Separation.Hausdorff

/-!
# Recognising a nonseparating compact set by its frontier

Two compact sets with connected complements in a noncompact
Hausdorff space coincide if their frontiers coincide. In particular
a homeomorphism carrying one frontier to the other must carry the
compact sets to one another.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact set containing a frontier and having preconnected
complement contains the whole compact region it bounds. -/
theorem subset_of_frontier_subset_of_preconnected_compl [NoncompactSpace X]
    {A B : Set X} (ha : IsCompact A) (hb : IsCompact B) (hc : IsPreconnected Bᶜ)
    (hf : frontier A ⊆ B) : A ⊆ B := by
  have hn : (A ∪ B)ᶜ.Nonempty := nonempty_compl.mpr (ha.union hb).ne_univ
  obtain ⟨z, hz⟩ := hn
  intro x hx
  by_contra h
  obtain ⟨y, hy, hy'⟩ := hc.inter_frontier_nonempty ⟨x, h, hx⟩
    ⟨z, fun h' ↦ hz (.inr h'), fun h' ↦ hz (.inl h')⟩
  exact hy (hf hy')

/-- Among nonseparating compacta the frontier determines the set. -/
theorem eq_of_frontier_eq_of_preconnected_compl [NoncompactSpace X] [T2Space X]
    {A B : Set X} (ha : IsCompact A) (hb : IsCompact B)
    (hc : IsPreconnected Aᶜ) (hd : IsPreconnected Bᶜ)
    (hf : frontier A = frontier B) : A = B :=
  (subset_of_frontier_subset_of_preconnected_compl ha hb hd
    (hf.subset.trans hb.isClosed.frontier_subset)).antisymm
    (subset_of_frontier_subset_of_preconnected_compl hb ha hc
      (hf.symm.subset.trans ha.isClosed.frontier_subset))

/-- A homeomorphism matching the frontiers of nonseparating compact
sets also matches the sets themselves. -/
theorem image_eq_of_image_frontier_eq_of_preconnected_compl [NoncompactSpace Y] [T2Space Y]
    {A : Set X} {B : Set Y} (ha : IsCompact A) (hb : IsCompact B)
    (hc : IsPreconnected Aᶜ) (hd : IsPreconnected Bᶜ) {e : X ≃ₜ Y}
    (he : e '' frontier A = frontier B) : e '' A = B := by
  rw [e.image_frontier] at he
  apply eq_of_frontier_eq_of_preconnected_compl (ha.image e.continuous) hb _ hd he
  rw [← image_compl_eq e.bijective]
  exact hc.image e e.continuous.continuousOn

end TopologyByExample
