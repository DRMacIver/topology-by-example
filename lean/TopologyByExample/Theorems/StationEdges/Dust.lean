/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.Edge
public import TopologyByExample.Theorems.StationEdges.Induction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Affine adjustment at totally disconnected contacts

Apply disjoint compact induction to the contact set. Its neighbourhood
is chosen before the error bound, so a compactness argument excludes
new contacts outside the prepared region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter Metric

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X : Type} [MetricSpace X] {a b : P → X} {K D : Set P} {O : Set X}

/-- A compact totally disconnected family of contacts of station lines
with a planar set admits small affine adjustment inside any neighbourhood
of the contacts. -/
theorem regularize_dust (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hd : IsCompact D) (hp : ∀ y ∈ D, y.2 = 0)
    (ht : IsTotallyDisconnected (K ∩ a ⁻¹' (b '' D))) (ho : IsOpen O)
    (hm : ∀ x ∈ K, a x ∈ b '' D → a x ∈ O ∧ Model a b x)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G O ∧ (∀ z, dist (G z) z < ε) ∧
      ∀ x ∈ K, Correct (G ∘ a) b D x := by
  let C := K ∩ a ⁻¹' (b '' D)
  have hD := (hd.image hb.continuous).isClosed
  have hc : IsCompact C := hk.inter_right (hD.preimage ha.continuous)
  have h : Patch a b K D C := by
    refine compact_induction hc ht (Patch a b K D) (Patch.empty a b K D)
      (fun _ _ ↦ Patch.union ha) fun x hx ↦ ?_
    obtain ⟨U, hu, hx', hU⟩ := near_model ha hb hk hl hp (hm x hx.1 hx.2).2
    exact ⟨U, hu, hx', fun S hs hS _ ↦ hU S hs hS⟩
  obtain ⟨W, hw, hW, -, h⟩ := h O ho fun x hx ↦ (hm x hx.1 hx.2).1
  have hne : a '' (K \ W) ⊆ (b '' D)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ he
    exact hx.2 (hW ⟨hx.1, he⟩)
  obtain ⟨δ, hδ, hs⟩ :=
    ((hk.inter_right hw.isClosed_compl).image ha.continuous).exists_cthickening_subset_open
      hD.isOpen_compl hne
  obtain ⟨G, hg, hdist, hG⟩ := h _ (lt_min hε hδ)
  refine ⟨G, hg, fun z ↦ (lt_min_iff.mp (hdist z)).1, fun x hx ↦ ?_⟩
  by_cases h : x ∈ W
  · exact hG x hx h
  intro hy
  exact (hs (mem_cthickening_of_dist_le _ _ _ _
    (mem_image_of_mem a (show x ∈ K \ W from ⟨hx, h⟩))
      (lt_min_iff.mp (hdist _)).2.le) hy).elim

assert_standard_axioms regularize_dust

end TopologyByExample.FixedPointIndex.Stations
