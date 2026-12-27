/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceTransfer
public import TopologyByExample.Spaces.RankedTraceRegular

/-!
# Regular subspaces of a proper extension

A missing limit can be positioned in every subspace that is dense on a nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem regular_nowhere (hr : Continuous r) (hn : ¬CompactSpace X)
    (S : Set (Space r)) [RegularSpace S] : IsNowhereDense (out '' S) := by
  let W := interior (closure (out '' S))
  by_contra h
  have hw : W.Nonempty := ne_empty_iff_nonempty.mp h
  obtain ⟨F, hf, t, ht, hm⟩ := defect hr hn
  obtain ⟨T, hc, hs, hT⟩ := exists_countable_dense_subset (place r Motion.unit '' F)
  have ht' : t ∈ closure T := closure_minimal hT isClosed_closure ht
  obtain ⟨g, hg, hsub⟩ := move_sample (t := t) interior_subset isOpen_interior hw hc
  obtain ⟨p, hp, he⟩ := hsub t (mem_insert _ _) hg
  have hne : out p ∉ place r g '' F := by
    rintro ⟨y, hy, hy'⟩
    exact hm ⟨y, hy, g.val.injective (hy'.trans he)⟩
  have ho := (Deleted.image g F hf (r := r)).closed.isOpen_compl.preimage
    (continuous_subtypeVal (p := (· ∈ S)))
  obtain ⟨V, hv, hpv, hV, hy⟩ := regular_patch (p := ⟨p, hp⟩)
    (ho.mem_nhds hne) (W := W) isOpen_interior (he.symm ▸ hg) interior_subset
  have hvt : g.val t ∈ V := he ▸ hpv
  obtain ⟨z, hz, hzt⟩ := mem_closure_iff.mp ht' _ (hv.preimage g.val.continuous) hvt
  obtain ⟨y, hys, hxy⟩ := hsub z (mem_insert_of_mem _ hzt) (hV hz)
  obtain ⟨x, hx, rfl⟩ := hs hzt
  exact hy ⟨y, hys⟩ (hxy.symm ▸ (show g.val (place r Motion.unit x) ∈ V from hz))
    ⟨x, hx, hxy.symm⟩

end TopologyByExample.RankedTrace
