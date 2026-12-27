/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.MetricSpace.Bounded

/-!
# Closed projection with bounded fibres over compact sets

To project a closed subset of a product to a compactly generated
Hausdorff factor, it suffices to bound the second coordinates over
each compact set by a compact set. This includes locally bounded
families with a proper metric target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Bornology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [CompactlyGeneratedSpace X]

/-- A closed relation whose second coordinates over each compact
set lie in some compact set has closed first projection. -/
theorem isClosed_fst_image_of_compact_bounds [TopologicalSpace Y] {S : Set (X × Y)}
    (hs : IsClosed S) (h : ∀ K : Set X, IsCompact K →
      ∃ L : Set Y, IsCompact L ∧ ∀ z ∈ S, z.1 ∈ K → z.2 ∈ L) :
    IsClosed (Prod.fst '' S) := by
  apply (CompactlyGeneratedSpace.isClosed_iff_of_t2 _).mpr
  intro K hk
  obtain ⟨L, hl, hsub⟩ := h K hk
  have he : (Prod.fst '' S) ∩ K = Prod.fst '' ((K ×ˢ L) ∩ S) := by
    ext x
    constructor
    · rintro ⟨⟨z, hz, rfl⟩, hK⟩
      exact ⟨z, ⟨⟨hK, hsub z hz hK⟩, hz⟩, rfl⟩
    · rintro ⟨z, ⟨hz, hz'⟩, rfl⟩
      exact ⟨mem_image_of_mem _ hz', hz.1⟩
  rw [he]
  exact (((hk.prod hl).inter_right hs).image continuous_fst).isClosed

/-- A boundedness criterion when the second factor has compact
closed bounded subsets. -/
theorem isClosed_fst_image_of_bounded [MetricSpace Y] [ProperSpace Y] {S : Set (X × Y)}
    (hs : IsClosed S) (h : ∀ K : Set X, IsCompact K →
      IsBounded (Prod.snd '' (S ∩ Prod.fst ⁻¹' K))) :
    IsClosed (Prod.fst '' S) := by
  apply isClosed_fst_image_of_compact_bounds hs
  intro K hk
  exact ⟨_, (h K hk).isCompact_closure, fun z hz hK ↦
    subset_closure (mem_image_of_mem _ (show z ∈ S ∩ Prod.fst ⁻¹' K from ⟨hz, hK⟩))⟩

end TopologyByExample
