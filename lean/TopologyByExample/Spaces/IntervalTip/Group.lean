/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IntervalTip.Base
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.CompactOpenSaturatedCover
import all TopologyByExample.Spaces.IntervalTip.Separation

/-!
# The compact-open group of the ray with an extra interval

Homeomorphisms preserve the original ray because its points are exactly
the closed points. Both pieces are compact Hausdorff and the compact
saturated sets have compact traces on each.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IntervalTip

open Space HomeoGroups

private theorem closed_point_iff (z : Space) : IsClosed {z} ↔ z ∈ range base := by
  constructor
  · intro h
    have he := (specializes_proj z).mem_closed h (mem_singleton z)
    exact ⟨proj z, he⟩
  rintro ⟨x, rfl⟩
  simpa only [image_singleton] using closed_base.isClosedMap {x} isClosed_singleton

private theorem base_invariant (e : Space ≃ₜ Space) (z : Space) :
    e z ∈ range base ↔ z ∈ range base := by
  rw [← closed_point_iff, ← closed_point_iff, ← image_singleton, e.isClosed_image]

/-- Composition and inversion are continuous for the compact-open topology. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup Space := by
  have : CompactOpenHomeoGroup (OnePoint LongRay) := compact_t2_compactOpenHomeoGroup
  have : CompactOpenHomeoGroup unitInterval := compact_t2_compactOpenHomeoGroup
  refine compactOpenHomeoGroup_of_saturated_cover closed_base.isEmbedding open_tip.isEmbedding
    union_pieces (fun hk _ ↦ closed_base.isCompact_preimage hk) compact_tip_trace base_invariant ?_
  have ht : range tip = (range base)ᶜ := by
    ext z
    cases z <;> simp
  intro e z
  rw [ht, mem_compl_iff, mem_compl_iff, base_invariant]

end TopologyByExample.IntervalTip
