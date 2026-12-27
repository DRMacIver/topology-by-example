/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionClosedGDelta
public import TopologyByExample.Spaces.ThinDeletionNoGDelta

/-!
# The countable metacompactness threshold

Countable subsets of the nowhere dense Cantor copy would be
Gδ in a countably metacompact refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [Uncountable X] {κ : Cardinal.{0}}

theorem no_countable_meta (h : κ < 𝔠) : ¬CountablyMetacompactSpace (Space X κ) := by
  intro hs
  obtain ⟨D, hd, hc, hn⟩ := small_not_gdelta (X := X) h
  refine hn (countable_gdelta (hc.preimage toBase.injective) ?_ ?_)
  · intro A ha
    have hA := isClosed_of_mem (mem_mono hd (image_subset_iff.mpr ha))
    rwa [preimage_image_eq _ toBase.injective] at hA
  · intro x _
    have hg := (isClosed_singleton (x := toBase x)).isGδ.preimage
      (continuous_toBase (J := ideal X κ))
    have he : (toBase ⁻¹' {toBase x} : Set (Space X κ)) = {x} := by
      ext y
      exact toBase.injective.eq_iff
    rwa [he] at hg

theorem meta_bound : CountablyMetacompactSpace (Space X κ) ↔ 𝔠 ≤ κ := by
  refine ⟨fun h ↦ le_of_not_gt fun hn ↦ no_countable_meta hn h, fun h ↦ ?_⟩
  have := (gdelta_bound (X := X)).mpr h
  exact GDeltaSpace.countablyMetacompact

end TopologyByExample.ThinDeletion
