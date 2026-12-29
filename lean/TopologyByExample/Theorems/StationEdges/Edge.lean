/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Patch
public import TopologyByExample.Theorems.StationEdges.Lines
public import TopologyByExample.Theorems.StationEdges.Transfer
import TopologyByExample.Theorems.PlaneContacts.Dimension

/-!
# The affine edge construction in one pair of chart patches

Use a common coordinate model on a neighbourhood of a compact part
of a station line. Work in a closed buffer, so that all requested
germs are controlled on a fixed smaller open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation Sweep

variable {X : Type} [MetricSpace X] {a b : P → X} {K D C : Set P}

private theorem on_model (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hp : ∀ y ∈ D, y.2 = 0)
    {H : P ≃ₜ P} (hH : Inside H univ) {U : Set P} (hu : IsOpen U)
    (hf : ∀ x ∈ U, a x = b (H x)) {s : ℝ} (hs : ∀ x ∈ U, x ∈ K → x.1 0 = s)
    (hC : C ⊆ U) (hc : IsCompact C) : Patch a b K D C := by
  intro O ho hm
  obtain ⟨W, hw, hw', hw'', -⟩ := exists_open_between_and_isCompact_closure hc
    (hu.inter (ho.preimage ha.continuous)) (subset_inter hC hm)
  have hwo : MapsTo a W O := fun x hx ↦ (hw'' (subset_closure hx)).2
  let T := K ∩ closure W
  have ht : IsCompact T := hk.inter_right isClosed_closure
  have htu : T ⊆ U := fun x hx ↦ (hw'' hx.2).1
  have hm' : H '' T ⊆ b ⁻¹' O := by
    rintro _ ⟨x, hx, rfl⟩
    rw [mem_preimage, ← hf _ (htu hx)]
    exact (hw'' hx.2).2
  obtain ⟨p, q, hne, he⟩ := line_segment ht (fun x hx ↦ hl.plane _ hx.1)
    fun x hx ↦ hs _ (htu hx) hx.1
  obtain ⟨R, hr, hr', hr'', hcR⟩ := exists_open_between_and_isCompact_closure
    (ht.image H.continuous) (ho.preimage hb.continuous) hm'
  refine ⟨W, hw, hw', hwo, fun ε hε ↦ ?_⟩
  obtain ⟨δ, hd, hδ⟩ := lift_control hb hcR hε
  obtain ⟨L, hl, hL, hl'⟩ := edge_position_three hH ht hne he hr (image_subset_iff.mp hr') hd
  obtain ⟨G, hg, hdist, hG⟩ := hδ _ (hl.mono subset_closure) hL
  refine ⟨G, hg.mono (image_subset_iff.mpr hr''), hdist, fun x hx hxw ↦ ?_⟩
  rintro ⟨y, hy, hy'⟩
  have hxt : x ∈ T := ⟨hx, subset_closure hxw⟩
  have heq : L (H x) = y := hb.injective (by
    rw [← hG, ← hf _ (htu hxt)]
    exact hy'.symm)
  refine ⟨H.trans L, hl' x hxt (by rw [heq, hp _ hy]), ?_⟩
  filter_upwards [hu.eventually_mem (htu hxt)] with z hz
  rw [comp_apply, hf _ hz, hG, Homeomorph.trans_apply]

/-- A compact part of the contact set in a sufficiently small neighbourhood
of a model point can be adjusted by the affine edge lemma. -/
theorem near_model (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hp : ∀ y ∈ D, y.2 = 0)
    {x : P} (h : Model a b x) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ C ⊆ U, IsCompact C → Patch a b K D C := by
  obtain ⟨H, hH, h⟩ := h
  obtain ⟨U, hu, hx⟩ := eventually_iff_exists_mem.mp h
  obtain ⟨W, hw, hw', hx'⟩ := mem_nhds_iff.mp hu
  obtain ⟨R, hr, hr', hs⟩ := hl.neighbourhood x
  exact ⟨_, hw'.inter hr, ⟨hx', hr'⟩, fun _ hC hc ↦
    on_model ha hb hk hl hp hH (hw'.inter hr)
      (fun z hz ↦ hx _ (hw hz.1)) (fun z hz ↦ hs _ hz.2) hC hc⟩

end TopologyByExample.FixedPointIndex.Stations
