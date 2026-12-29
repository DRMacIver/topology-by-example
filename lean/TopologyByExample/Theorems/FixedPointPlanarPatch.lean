/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Thickening

/-!
# A compact patch surrounding near contacts

Thicken the compact preimage of the contact set inside the given
patch. A uniform separation from the remaining compact part gives
room to move the other set without creating new contacts there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {D X : Type} [MetricSpace D] [ProperSpace D] [MetricSpace X]

/-- Capture near contacts on a compact part of a parametrised set in
the interior of a compact subset mapping into a prescribed open set. -/
theorem contact_patch {a : D → X} (ha : Continuous a)
    {Y : Set X} (hy : IsCompact Y) {C : Set D} (hc : IsCompact C)
    {O : Set X} (ho : IsOpen O) (hs : Y ∩ a '' C ⊆ O) :
    ∃ (Q : Set D) (r : ℝ), IsCompact Q ∧ Q ⊆ a ⁻¹' O ∧ 0 < r ∧
      ∀ y ∈ Y, ∀ p ∈ C, dist (a p) y < r → p ∈ interior Q := by
  let T := C ∩ a ⁻¹' Y
  have ht : IsCompact T := hc.inter_right (hy.isClosed.preimage ha)
  have hto : T ⊆ a ⁻¹' O := fun p hp ↦ hs ⟨hp.2, mem_image_of_mem a hp.1⟩
  obtain ⟨δ, hδ, hu⟩ := ht.exists_cthickening_subset_open (ho.preimage ha) hto
  let Q := cthickening δ T
  have htq : T ⊆ interior Q := (self_subset_thickening hδ T).trans
    (thickening_subset_interior_cthickening δ T)
  let B := a '' (C ∩ (interior Q)ᶜ)
  have hb : IsCompact B := (hc.inter_right isOpen_interior.isClosed_compl).image ha
  have hsub : Y ⊆ Bᶜ := by
    rintro _ hy' ⟨p, ⟨hp, hq⟩, rfl⟩
    exact hq (htq ⟨hp, hy'⟩)
  obtain ⟨r, hr, hd⟩ := hy.exists_cthickening_subset_open hb.isClosed.isOpen_compl hsub
  refine ⟨Q, r, ht.cthickening, hu, hr, fun y hy' p hp hdist ↦ ?_⟩
  by_contra h
  exact hd (mem_cthickening_of_dist_le _ _ _ _ hy' hdist.le)
    (mem_image_of_mem a (show p ∈ C ∩ (interior Q)ᶜ from ⟨hp, h⟩))

end TopologyByExample.FixedPointIndex
