/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationEdges.One
public import TopologyByExample.Theorems.StationEdges.Region
public import TopologyByExample.Theorems.StationEdges.Separate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Regularisation in both charts

Work off the line family in the second chart. Once the contacts involving
the first family are affine, the reverse adjustment leaves them intact by
using support disjoint from that first family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Stations
open Cancellation

variable {X : Type} [MetricSpace X] {a b : P → X} {K D : Set P} {O : Set X}
    {ε : ℝ}

private theorem move_off (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hd : IsCompact D) (hp : ∀ y ∈ D, y.2 = 0)
    (hs : K ⊆ D) (h : Region a b D O) (hsep : Disjoint (a '' K) (b '' K))
    (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G (O \ b '' K) ∧ (∀ z, dist (G z) z < ε) ∧
      (∀ x ∈ K, Correct (G ∘ a) b D x) ∧ Disjoint ((G ∘ a) '' K) (b '' K) := by
  have ho := h.isOpen.sdiff (hk.image hb.continuous).isClosed
  have ht : a '' K ∩ b '' D ⊆ O \ b '' K :=
    fun _ hx ↦ ⟨h.cover ⟨image_mono hs hx.1, hx.2⟩, disjoint_left.mp hsep hx.1⟩
  obtain ⟨G, hg, hdist, hG⟩ := one_side ha hb hk hl hd hp ho ht
    (sdiff_subset.trans h.right) (fun x hx ↦ h.models x hx.1) hε
  refine ⟨G, hg, hdist, hG, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx, rfl⟩ hy
  have he : a x = G (a x) := G.injective (hg.fix (fun h ↦ h.2 hy)).symm
  exact disjoint_left.mp hsep (mem_image_of_mem _ hx) (he.symm ▸ hy)

private theorem two_sides (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hd : IsCompact D) (hp : ∀ y ∈ D, y.2 = 0)
    (hs : K ⊆ D) (h : Region a b D O) (hsep : Disjoint (a '' K) (b '' K))
    (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G O ∧ (∀ z, dist (G z) z < ε) ∧
      ∀ x ∈ D, ∀ y ∈ D, G (a x) = b y → x ∈ K ∨ y ∈ K → Regular (G ∘ a) b x := by
  obtain ⟨G, hg, hgd, hgc, hsep'⟩ := move_off ha hb hk hl hd hp hs h hsep (half_pos hε)
  have hr := (h.change hb (hg.mono sdiff_subset)).reverse hb
  have he := G.isOpenEmbedding.comp ha
  obtain ⟨H, hh, hhd, hhc, -⟩ := move_off hb he hk hl hd hp hs hr hsep'.symm (half_pos hε)
  refine ⟨G.trans H.symm, (hg.mono sdiff_subset).trans (hh.symm.mono sdiff_subset),
    fun z ↦ ?_, fun x hx y hy hxy hmem ↦ ?_⟩
  · have ht := hhd (H.symm (G z))
    rw [Homeomorph.apply_symm_apply, dist_comm] at ht
    exact (dist_triangle _ (G z) _).trans_lt ((add_lt_add ht (hgd _)).trans_eq (add_halves ε))
  rcases hmem with hx' | hy'
  · have hn : G (a x) ∉ O \ (G ∘ a) '' K := fun e ↦ e.2 (mem_image_of_mem _ hx')
    have hc := (hgc x hx').congr
      (c := (G.trans H.symm) ∘ a) ((he.continuous.tendsto x).eventually (hh.symm.germ hn))
    exact hc ⟨_, hy, hxy.symm⟩
  have hyx : H (b y) = G (a x) := (H.symm_apply_eq.mp hxy).symm
  have hc := hhc y hy' ⟨x, hx, hyx.symm⟩
  obtain ⟨L, hL, hl⟩ := hc.reverse he.injective hyx
  refine ⟨L, hL, ?_⟩
  filter_upwards [hl] with z hz
  exact H.symm_apply_eq.mpr hz

/-- Make the chart change affine at contacts whose source or target
belongs to the designated line family. -/
theorem both [CompactSpace X] (ha : IsOpenEmbedding a) (hb : IsOpenEmbedding b)
    (hk : IsCompact K) (hl : Lines K) (hd : IsCompact D) (hp : ∀ y ∈ D, y.2 = 0)
    (hs : K ⊆ D) (h : Region a b D O) (hε : 0 < ε) :
    ∃ G : X ≃ₜ X, Inside G O ∧ (∀ z, dist (G z) z < ε) ∧
      ∀ x ∈ D, ∀ y ∈ D, G (a x) = b y → x ∈ K ∨ y ∈ K → Regular (G ∘ a) b x := by
  obtain ⟨G, hg, hgd, hsep⟩ := separate ha hb hk hl h.isOpen
    ((inter_subset_inter (image_mono hs) (image_mono hs)).trans h.cover) (half_pos hε)
  obtain ⟨H, hh, hhd, hH⟩ := two_sides (G.isOpenEmbedding.comp ha) hb hk hl hd hp hs
    (h.change hb hg) hsep (half_pos hε)
  exact ⟨G.trans H, hg.trans hh, fun z ↦ (dist_triangle _ (G z) _).trans_lt
    ((add_lt_add (hhd _) (hgd _)).trans_eq (add_halves ε)), hH⟩

assert_standard_axioms both

end TopologyByExample.FixedPointIndex.Stations
