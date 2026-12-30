/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SuccessorTails.Properties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Compact tests for the successor-tail topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OmegaOneEventualSuccessors

noncomputable section

/-- The inverse to the coarsening preserves all compact tests. -/
theorem continuous_iff {D : Type} [TopologicalSpace D] [CompactlyGeneratedSpace D]
    (f : D → Space) : Continuous f ↔ Continuous (toO ∘ f) := by
  refine ⟨fun hf ↦ ?_, fun hf ↦ continuous_ofO.comp hf⟩
  refine continuous_from_compactlyGeneratedSpace _ fun K _ _ _ g hg ↦ ?_
  have h := hf.comp hg
  exact (continuousOn_toO (isCompact_range h)).comp_continuous h (fun x ↦ mem_range_self x)

/-- Even an arbitrary product has the same compact tests as the ordinal product. -/
theorem continuous_pi_iff_order {D ι : Type} [TopologicalSpace D] [CompactlyGeneratedSpace D]
    (f : D → ι → Space) : Continuous f ↔ Continuous (fun x i ↦ toO (f x i)) := by
  rw [continuous_pi_iff, continuous_pi_iff]
  exact forall_congr' fun i ↦ continuous_iff (fun x ↦ f x i)

theorem compact_iff (A : Set Space) : IsCompact A ↔ IsCompact (toO '' A) := by
  refine ⟨fun h ↦ h.image_of_continuousOn (continuousOn_toO h), fun h ↦ ?_⟩
  have hc := h.image continuous_ofO
  rwa [image_image, show (fun x ↦ ofO (toO x)) = id from rfl, image_id] at hc

end

end TopologyByExample.OmegaOneEventualSuccessors
