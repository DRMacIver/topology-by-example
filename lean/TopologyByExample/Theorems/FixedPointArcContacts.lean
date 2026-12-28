/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointGraphPerturb
public import TopologyByExample.Theorems.FixedPointMoveOffPlane
public import TopologyByExample.Theorems.FixedPointChartArc
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Intersections of an arc and its image

Postcompose by an isotopy so the image of a straight arc meets the
original arc only in fixed points, preserving the whole fixed set.
Use a compact exhaustion of the nonfixed parameters and the graph
avoidance lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Arrange that the arc and its image meet only at fixed points,
without changing any of the fixed points or creating new ones. -/
theorem remove_arc_contacts (hm : 4 ≤ m)
    {e : V → X} (he : IsOpenEmbedding e) {v : V} (hv : v ≠ 0) (hn : ‖v‖ < 1)
    (h : X ≃ₜ X) :
    ∃ G ∈ Isotopy.supportedIn (range e ∩ {x | h x ≠ x}),
      (∀ x, G.map 1 (h x) = x ↔ h x = x) ∧
      ∀ s, G.map 1 (h (chartArc e v s)) ∈ range (chartArc e v) →
        h (chartArc e v s) = chartArc e v s := by
  let b := chartArc e v
  have hb := chartArc.onChartLines he hv hn
  have hc : Continuous b := chartArc.continuous he v
  let O := range e ∩ {x | h x ≠ x}
  have ho : IsOpen O := he.isOpen_range.inter (isOpen_ne_fun h.continuous continuous_id)
  obtain ⟨C, hC, hCs, hCe, -⟩ := (isOpen_ne_fun (h.continuous.comp hc) hc).exists_iUnion_isClosed
  let R (n) := (b '' C n) ×ˢ range b
  have hr (n) : IsClosed (R n) :=
    ((hC n).isCompact.image hc).isClosed.prod (isCompact_range hc).isClosed
  suffices ∃ G ∈ Isotopy.supportedIn O, (∀ x, G.map 1 (h x) = x ↔ h x = x) ∧
      ∀ n x, (x, G.map 1 (h x)) ∉ R n by
    obtain ⟨G, hG, hg, hmiss⟩ := this
    refine ⟨G, hG, hg, fun s hs ↦ ?_⟩
    by_contra h'
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show s ∈ ⋃ n, C n from hCe.symm ▸ h')
    exact hmiss n _ ⟨mem_image_of_mem b hn, hs⟩
  let L := range fun s : I ↦ (s : ℝ) • v
  have hL : IsCompact L := isCompact_range (continuous_subtypeVal.smul continuous_const)
  have heL : e '' L = range b := (range_comp e _).symm
  have hp : ∀ y ∈ L, y ∈ Submodule.span ℝ ({v, (0 : V)} : Set V) := by
    rintro _ ⟨s, rfl⟩
    exact Submodule.smul_mem _ _ (Submodule.subset_span (mem_insert _ _))
  apply Isotopy.perturb_graph (O := O) h.continuous (fun _ hx ↦ hx.2) hr
  intro F _ hF n
  let := isCompact_iff_compactSpace.mp (hC n).isCompact
  let g := h.trans (F.map 1)
  let a := g ∘ b ∘ ((↑) : C n → I)
  have ha : OnChartLines m a := (hb.restrict (hC n).isClosedEmbedding_subtypeVal).move g
  have hsub : range a ∩ (e '' L) ⊆ O := by
    rintro _ ⟨⟨x, rfl⟩, hx⟩
    refine ⟨image_subset_range _ _ hx, fun h' ↦ ?_⟩
    have hfix : g (a x) = a x := (hF _).mpr h'
    exact hCs n x.property ((hF _).mp (g.injective hfix))
  obtain ⟨D, hd, hD, hcl⟩ := normal_exists_closure_subset
    ((isCompact_range ha.embedding.continuous).isClosed.inter (hL.image he.continuous).isClosed)
    ho hsub
  refine ⟨D, hd, hcl, fun ε hε ↦ ?_⟩
  obtain ⟨H, hH, hsmall, hmiss⟩ := ha.move_off_plane hm he hL hp hd hD hε
  refine ⟨H, hH, hsmall, fun x hx ↦ ?_⟩
  obtain ⟨⟨s, hs, rfl⟩, hs'⟩ := hx
  rw [heL] at hmiss
  exact hmiss ⟨s, hs⟩ hs'

assert_standard_axioms OnChartLines.move_off_plane
assert_standard_axioms remove_arc_contacts

end TopologyByExample.FixedPointIndex
