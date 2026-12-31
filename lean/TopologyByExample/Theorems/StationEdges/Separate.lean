/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Frame
import TopologyByExample.Theorems.ArcAvoidance.Verticals
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Separating the two line families

The lines may be straight in entirely different coordinates. Use ambient
separation of parallel chart lines after interchanging the normal and
level coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation ArcAvoidance

variable {X : Type} [MetricSpace X] {a b : P → X} {K : Set P} {O : Set X}

private theorem family (hk : IsCompact K) (hl : Lines K)
    (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b) :
    SeparablePair (a '' K) (b '' K) := by
  let S := (fun x : P ↦ x.1 0) '' K
  have hi : interior S = ∅ :=
    interior_eq_empty_iff_dense_compl.mpr (hl.finite.countable.dense_compl ℝ)
  have hc : IsCompact S := hl.finite.isCompact
  have h (j : P → X) (y) (hy : y ∈ j '' K) :
      ∃ s ∈ S, ∃ z : ℝ, y = (j ∘ frame.symm) (s, 0, z) := by
    obtain ⟨x, hx, rfl⟩ := hy
    refine ⟨_, mem_image_of_mem _ hx, x.1 1, congrArg j ?_⟩
    apply frame.eq_symm_apply.mpr
    change (x.1 0, x.2, x.1 1) = (x.1 0, 0, x.1 1)
    rw [hl.plane _ hx]
  exact separable_families (ha.comp frame.symm.isOpenEmbedding) hc hi
    (hk.image ha.continuous) (h a) (hb.comp frame.symm.isOpenEmbedding) hc hi
      (hk.image hb.continuous) (h b)

/-- A preliminary movement makes the two station sets disjoint. -/
theorem separate [CompactSpace X] (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (ho : IsOpen O) (hs : a '' K ∩ b '' K ⊆ O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G O ∧ (∀ z, dist (G z) z < ε) ∧
      Disjoint ((G ∘ a) '' K) (b '' K) := by
  obtain ⟨W, hw, hw', hw'', hc⟩ := exists_open_between_and_isCompact_closure
    ((hk.image ha.continuous).inter_right (hk.image hb.continuous).isClosed) ho hs
  obtain ⟨F, hf, hd, h⟩ := family hk hl ha hb (.refl X) (.refl X) hw
    (by simpa using hw') hε
  refine ⟨F.map 1, ⟨closure W, hw'', hc, fun _ hx ↦ hf 1 _ (fun h ↦ hx (subset_closure h))⟩,
    hd 1, ?_⟩
  rw [image_comp]
  simpa using h

end TopologyByExample.FixedPointIndex.Stations
