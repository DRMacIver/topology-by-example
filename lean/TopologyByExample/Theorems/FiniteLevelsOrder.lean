/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
public import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# First countability from local orders and countable tightness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

/-- A countably tight, locally orderable space is first countable.
The ordered neighbourhood need not be open. -/
theorem first_countable {X : Type*} [TopologicalSpace X] [CountablyTightSpace X]
    [h : LocallyOrderableSpace X] : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hu, ho⟩ := h.out x
  have : CountablyTightSpace U := CountablyTightSpace.subtype U
  have : FirstCountableTopology U :=
    CompactHausdorff.linearlyOrderable_countablyTight_firstCountable ho
  let y : U := ⟨x, mem_of_mem_nhds hu⟩
  have he : Filter.map Subtype.val (𝓝 y) = 𝓝 x :=
    map_nhds_subtypeVal_eq_nhds y.property hu
  rw [← he]
  infer_instance

end TopologyByExample.FiniteLevels
