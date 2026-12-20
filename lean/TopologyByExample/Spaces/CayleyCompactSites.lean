/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactRigidity

/-!
# The sources of a compact labelled network

The source vertices form a closed invariant copy of the vertex index space.
Their complement is dense since even the endpoints lie in the closure of the
corresponding twice punctured square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Cayley.Compact.Diagram

variable {B E : Type} [TopologicalSpace B] [TopologicalSpace E] (D : Diagram B E)
  [TotallySeparatedSpace E] [TotallySeparatedSpace B] [CompactSpace E] [T2Space E] [T2Space B]

theorem maps_sources (h : D.Point ≃ₜ D.Point) :
    MapsTo h (range (D.vertex false)) (range (D.vertex false)) := by
  rintro _ ⟨b, rfl⟩
  have hex : ∃ e, D.endpoint false e = b := by
    by_contra! hn
    exact D.many false b (countable_empty.mono fun e he ↦ (hn e he).elim)
  obtain ⟨e, rfl⟩ := hex
  obtain ⟨f, -, he, -⟩ := D.preserves h e
  exact ⟨_, (he false).symm⟩

omit [TotallySeparatedSpace E] [TotallySeparatedSpace B] in
theorem dense_non_sources : Dense (range (D.vertex false))ᶜ := by
  intro x
  obtain ⟨⟨e, z⟩, rfl⟩ := D.surj x
  have hs : D.zone univ ⊆ (range (D.vertex false))ᶜ := by
    rintro _ hx ⟨b, rfl⟩
    exact hx
  apply closure_mono ((D.strip_zone e).trans hs)
  rw [D.closure_strip]
  exact mem_range_self z

end TopologyByExample.Cayley.Compact.Diagram
