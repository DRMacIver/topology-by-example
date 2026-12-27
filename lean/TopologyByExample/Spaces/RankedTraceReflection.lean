/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceHereditary

/-!
# Reflecting hereditary separability

Pull back a countable sample through the closed embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem hs_iff (hr : Continuous r) :
    HereditarilySeparableSpace (Space r) ↔ HereditarilySeparableSpace X := by
  refine ⟨fun _ ↦ hereditarilySeparableSpace_of_forall_subset_closure fun A ↦ ?_,
    fun _ ↦ hs hr⟩
  let e := embed r Motion.unit
  have he : IsClosedEmbedding e := closed_embedding hr _
  obtain ⟨D, hd, hc, ht⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure (e '' A)
  refine ⟨e ⁻¹' D, (preimage_mono hd).trans (preimage_image_eq _ he.injective).le,
    hc.preimage he.injective, ?_⟩
  rw [he.isEmbedding.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range, inter_eq_self_of_subset_left
      (hd.trans (image_subset_range _ _))]
  exact image_subset_iff.mp ht

end TopologyByExample.RankedTrace
