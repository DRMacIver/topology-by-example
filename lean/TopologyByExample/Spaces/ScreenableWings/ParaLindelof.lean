/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScreenableWings.Cover
public import TopologyByExample.Theorems.Refinements

/-!
# The split wings space is para-Lindelöf

The refinement by two disjoint families of wings and the remaining links
is locally countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.ScreenableWings

instance : ParaLindelofSpace Space where
  refineCover A ho hc := by
    obtain ⟨T, ht, hr, he⟩ := para_lindelof A ho hc
    refine ⟨fun _ ↦ T, fun _ ↦ ⟨fun V hv ↦ (hr V hv).1, he, fun V hv ↦ (hr V hv).2⟩, ?_⟩
    intro p
    obtain ⟨U, hu, hp, h⟩ := ht p
    refine ⟨U, hu.mem_nhds hp, ?_⟩
    change {V ∈ T | (V ∩ U).Nonempty}.Countable
    apply h.mono
    rintro V ⟨hv, x, hx, hx'⟩
    exact ⟨hv, x, hx', hx⟩

end TopologyByExample.ScreenableWings
