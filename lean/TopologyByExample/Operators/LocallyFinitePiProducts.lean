/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
import Mathlib.Tactic.TypeStar

/-!
# Sigma-locally finite π-bases in sums and products

Use the rectangular families for products. In the converse direction
a countable somewhere dense set in the second factor permits taking
sections at countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonempty countable index type may be used instead of the natural numbers. -/
theorem of_levels {J : Type*} [Nonempty J] [Countable J] {ι : J → Type*}
    {F : ∀ n, ι n → Set X} (ho : ∀ n i, IsOpen (F n i)) (hl : ∀ n, LocallyFinite (F n))
    (hr : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n i, (F n i).Nonempty ∧ F n i ⊆ U) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat J
  refine of_indexed (fun n ↦ ho (f n)) (fun n ↦ hl (f n)) fun U hu hn ↦ ?_
  obtain ⟨j, i, hi, hs⟩ := hr U hu hn
  obtain ⟨n, rfl⟩ := hf j
  exact ⟨n, i, hi, hs⟩

private theorem locallyFinite_image {ι : Type*} {F : ι → Set X} (hl : LocallyFinite F)
    {f : X → Y} (hf : IsOpenEmbedding f) (hc : IsClosed (range f)) :
    LocallyFinite (fun i ↦ f '' F i) := by
  intro y
  by_cases hy : y ∈ range f
  · obtain ⟨x, rfl⟩ := hy
    obtain ⟨U, hu, h⟩ := hl x
    refine ⟨_, hf.isOpenMap.image_mem_nhds hu, h.subset ?_⟩
    rintro i ⟨_, ⟨z, hz, rfl⟩, w, hw, he⟩
    exact ⟨z, hz, hf.injective he ▸ hw⟩
  refine ⟨_, hc.isOpen_compl.mem_nhds hy, finite_empty.subset ?_⟩
  rintro i ⟨_, ⟨x, _, rfl⟩, hx⟩
  exact (hx (mem_range_self _)).elim

/-- A sum admits such a π-base if and only if both summands do. -/
theorem sum_iff :
    SigmaLocallyFinitePiBase (X ⊕ Y) ↔ SigmaLocallyFinitePiBase X ∧ SigmaLocallyFinitePiBase Y := by
  refine ⟨fun h ↦ ⟨h.of_isOpenEmbedding .inl, h.of_isOpenEmbedding .inr⟩, ?_⟩
  rintro ⟨⟨B, hb, hl⟩, ⟨C, hc, hk⟩⟩
  let F n := Sum.elim (fun b : B n ↦ Sum.inl '' (b : Set X))
    (fun c : C n ↦ Sum.inr '' (c : Set Y))
  have hf (n) : LocallyFinite (F n) :=
    (locallyFinite_image (hl n) .inl isClosed_range_inl).sumElim
      (locallyFinite_image (hk n) .inr isClosed_range_inr)
  refine of_indexed ?_ hf ?_
  · rintro n (b | c)
    · exact isOpenMap_inl _ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1
    exact isOpenMap_inr _ (hc.1 _ (mem_iUnion.mpr ⟨n, c.property⟩)).1
  rintro U hu ⟨x | y, hx⟩
  · obtain ⟨V, hv, hs⟩ := hb.2 _ (hu.preimage continuous_inl) ⟨x, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨n, .inl ⟨V, hn⟩, (hb.1 V hv).2.image _, image_subset_iff.mpr hs⟩
  obtain ⟨V, hv, hs⟩ := hc.2 _ (hu.preimage continuous_inr) ⟨y, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact ⟨n, .inr ⟨V, hn⟩, (hc.1 V hv).2.image _, image_subset_iff.mpr hs⟩

private theorem locallyFinite_prod {ι κ : Type*} {F : ι → Set X} {G : κ → Set Y}
    (hf : LocallyFinite F) (hg : LocallyFinite G) :
    LocallyFinite (fun i : ι × κ ↦ F i.1 ×ˢ G i.2) := by
  rintro ⟨x, y⟩
  obtain ⟨U, hu, h⟩ := hf x
  obtain ⟨V, hv, k⟩ := hg y
  refine ⟨_, prod_mem_nhds hu hv, (h.prod k).subset ?_⟩
  rintro ⟨i, j⟩ ⟨⟨a, b⟩, ⟨ha, hb⟩, hau, hbv⟩
  exact ⟨⟨a, ha, hau⟩, ⟨b, hb, hbv⟩⟩

/-- Products preserve the existence of a sigma-locally finite π-base. -/
theorem prod (hx : SigmaLocallyFinitePiBase X) (hy : SigmaLocallyFinitePiBase Y) :
    SigmaLocallyFinitePiBase (X × Y) := by
  obtain ⟨B, hb, hl⟩ := hx
  obtain ⟨C, hc, hk⟩ := hy
  let F (p : ℕ × ℕ) (q : B p.1 × C p.2) := (q.1 : Set X) ×ˢ (q.2 : Set Y)
  have hf p : LocallyFinite (F p) := locallyFinite_prod (hl p.1) (hk p.2)
  refine of_levels (fun p q ↦ ?_) hf ?_
  · exact (hb.1 _ (mem_iUnion.mpr ⟨p.1, q.1.property⟩)).1.prod
      (hc.1 _ (mem_iUnion.mpr ⟨p.2, q.2.property⟩)).1
  rintro W hw ⟨⟨x, y⟩, hxy⟩
  obtain ⟨U, V, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp hw x y hxy
  obtain ⟨A, ha, hau⟩ := hb.2 U hu ⟨x, hx⟩
  obtain ⟨D, hd, hdv⟩ := hc.2 V hv ⟨y, hy⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  obtain ⟨m, hm⟩ := mem_iUnion.mp hd
  exact ⟨(n, m), (⟨A, hn⟩, ⟨D, hm⟩), (hb.1 A ha).2.prod (hc.1 D hd).2,
    (Set.prod_mono hau hdv).trans hs⟩

/-- A countable set with somewhere dense closure in the second factor suffices
for descent to the first factor. -/
theorem of_prod_of_somewhereDense (h : SigmaLocallyFinitePiBase (X × Y))
    {D : Set Y} (hd : D.Countable) (hn : (interior (closure D)).Nonempty) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨B, hb, hl⟩ := h
  have : Countable D := hd
  have : Nonempty D := (hn.mono interior_subset).of_closure.to_subtype
  let f (y : D) (x : X) := (x, y.val)
  have hc (y : D) : Continuous (f y) := continuous_id.prodMk continuous_const
  let F (p : ℕ × D) (b : B p.1) := f p.2 ⁻¹' (b : Set (X × Y))
  have hf (p) : LocallyFinite (F p) := (hl p.1).preimage_continuous (hc p.2)
  refine of_levels (F := F) (fun p b ↦ (hb.1 _ (mem_iUnion.mpr ⟨p.1, b.property⟩)).1.preimage
    (hc p.2)) hf ?_
  intro U hu hnu
  obtain ⟨V, hv, hs⟩ := hb.2 _ (hu.prod isOpen_interior) (hnu.prod hn)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  obtain ⟨⟨x, y⟩, hxy⟩ := (hb.1 V hv).2
  obtain ⟨z, hz, hzd⟩ := mem_closure_iff.mp (interior_subset (hs hxy).2)
    _ ((hb.1 V hv).1.preimage (continuous_const.prodMk continuous_id)) hxy
  exact ⟨(n, ⟨z, hzd⟩), ⟨V, hn⟩, ⟨x, hz⟩, fun _ hx ↦ (hs hx).1⟩

/-- Nonempty separable factors permit descent. -/
theorem of_prod_of_separable [Nonempty Y] [SeparableSpace Y]
    (h : SigmaLocallyFinitePiBase (X × Y)) : SigmaLocallyFinitePiBase X := by
  obtain ⟨D, hd, hg⟩ := exists_countable_dense Y
  exact h.of_prod_of_somewhereDense hd (by rw [hg.closure_eq, interior_univ]; exact univ_nonempty)

/-- An isolated point of the second factor also suffices. -/
theorem of_prod_of_isolated [hy : HasIsolatedPoint Y] (h : SigmaLocallyFinitePiBase (X × Y)) :
    SigmaLocallyFinitePiBase X := by
  obtain ⟨y, hy⟩ := hy
  refine h.of_prod_of_somewhereDense (countable_singleton y) ?_
  exact (singleton_nonempty y).mono (interior_maximal subset_closure hy)

end TopologyByExample.SigmaLocallyFinitePiBase
