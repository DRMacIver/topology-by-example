/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Products of spaces with k-networks

Only one factor needs to be R₁ for products of spaces with countable or
σ-locally finite k-networks. Pass to the Kolmogorov quotient of this
factor and shrink tubes around the compact fibres of the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem compact_rectangle [T2Space Y] {K U : Set (X × Y)}
    (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) {p : X × Y} (hp : p ∈ K) :
    ∃ (V : Set X) (W : Set Y), IsOpen V ∧ IsOpen W ∧ V ×ˢ W ⊆ U ∧
      ∃ A ∈ 𝓝[K] p, IsCompact A ∧ A ⊆ V ×ˢ W := by
  let F := Prod.fst '' (K ∩ Prod.snd ⁻¹' {p.2})
  have hf : IsCompact F :=
    (hk.inter_right (isClosed_singleton.preimage continuous_snd)).image continuous_fst
  have hfu : F ×ˢ {p.2} ⊆ U := by
    rintro ⟨x, y⟩ ⟨⟨z, ⟨hz, he⟩, hx⟩, hy⟩
    have heq : z = (x, y) := Prod.ext hx (Eq.trans he (Eq.symm hy))
    exact hs (heq ▸ hz)
  obtain ⟨V, W, hv, hw, hfv, hy, hvw⟩ := generalized_tube_lemma hf isCompact_singleton hu hfu
  let T := Prod.snd '' (K \ Prod.fst ⁻¹' V)
  have ht : IsClosed T := ((hk.diff (hv.preimage continuous_fst)).image continuous_snd).isClosed
  have hpt : p.2 ∉ T := by
    rintro ⟨z, ⟨hz, hnv⟩, he⟩
    exact hnv (hfv ⟨z, ⟨hz, he⟩, rfl⟩)
  let L := Prod.snd '' K
  have : CompactSpace L := isCompact_iff_compactSpace.mp (hk.image continuous_snd)
  let q : L := ⟨p.2, mem_image_of_mem _ hp⟩
  have hq : q ∈ Subtype.val ⁻¹' (W \ T) := ⟨hy rfl, hpt⟩
  obtain ⟨D, hd, hds, hdc⟩ := local_compact_nhds
    (((hw.sdiff ht).preimage continuous_subtypeVal).mem_nhds hq)
  have hm : Subtype.val '' D ∈ 𝓝[L] p.2 := mem_nhds_subtype_iff_nhdsWithin.mp hd
  have ha := continuous_snd.continuousWithinAt.tendsto_nhdsWithin_image
    (x := p) (s := K) hm
  refine ⟨V, W, hv, hw, hvw, K ∩ Prod.snd ⁻¹' (Subtype.val '' D),
    Filter.inter_mem self_mem_nhdsWithin ha,
    hk.inter_right ((hdc.image continuous_subtypeVal).isClosed.preimage continuous_snd), ?_⟩
  rintro z ⟨hz, d, hd', he⟩
  have hwt : z.2 ∈ W \ T := he ▸ hds hd'
  exact ⟨by_contra fun h ↦ hwt.2 ⟨z, ⟨hz, h⟩, rfl⟩, hwt.1⟩

/-- If one factor is Hausdorff, products of members of two k-networks
form a k-network. -/
public theorem IsKNetwork.of_rectangles_t2 [T2Space Y]
    {B : Set (Set X)} {C : Set (Set Y)} {D : Set (Set (X × Y))}
    (hB : IsKNetwork B) (hC : IsKNetwork C)
    (hD : ∀ b ∈ B, ∀ c ∈ C, b ×ˢ c ∈ D) : IsKNetwork D := by
  intro K hk U hu hs
  let P := fun A : Set (X × Y) ↦ ∃ F ⊆ D, F.Finite ∧ A ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U
  refine hk.induction_on (p := P) ⟨∅, empty_subset _, finite_empty, empty_subset _, by simp⟩
    ?_ ?_ ?_
  · rintro _ _ h ⟨F, hf, hfin, hfK, hfU⟩
    exact ⟨F, hf, hfin, h.trans hfK, hfU⟩
  · rintro _ _ ⟨F, hf, hfin, hfK, hfU⟩ ⟨G, hg, hgin, hgK, hgU⟩
    refine ⟨F ∪ G, union_subset hf hg, hfin.union hgin, ?_⟩
    rw [sUnion_union]
    exact ⟨union_subset_union hfK hgK, union_subset hfU hgU⟩
  intro p hp
  obtain ⟨V, W, hv, hw, hvw, A, ha, hc, has⟩ := compact_rectangle hk hu hs hp
  obtain ⟨F, hf, hfin, hfA, hfV⟩ := hB _ (hc.image continuous_fst) V hv
    (image_subset_iff.mpr fun _ h ↦ (has h).1)
  obtain ⟨G, hg, hgin, hgA, hgW⟩ := hC _ (hc.image continuous_snd) W hw
    (image_subset_iff.mpr fun _ h ↦ (has h).2)
  refine ⟨A, ha, image2 Set.prod F G, ?_, hfin.image2 _ hgin, ?_, ?_⟩
  · rintro _ ⟨b, hb, c, hc', rfl⟩
    exact hD b (hf hb) c (hg hc')
  · intro z hz
    obtain ⟨b, hb, hzb⟩ := mem_sUnion.mp (hfA (mem_image_of_mem _ hz))
    obtain ⟨c, hc', hzc⟩ := mem_sUnion.mp (hgA (mem_image_of_mem _ hz))
    exact mem_sUnion.mpr ⟨_, mem_image2_of_mem hb hc', hzb, hzc⟩
  · apply sUnion_subset
    rintro _ ⟨b, hb, c, hc', rfl⟩
    exact (prod_mono ((subset_sUnion_of_mem hb).trans hfV)
      ((subset_sUnion_of_mem hc').trans hgW)).trans hvw

/-- A countable k-network passes to a factor if the other is nonempty. -/
public theorem CountableKNetwork.of_product [Nonempty Y] (h : CountableKNetwork (X × Y)) :
    CountableKNetwork X :=
  of_isInducing (isInducing_prodMkLeft (Classical.arbitrary Y))

/-- Countable k-networks pass to products when one factor is R₁. -/
public theorem CountableKNetwork.product_of_r1 (h : CountableKNetwork X)
    (k : CountableKNetwork Y) (hr : R1Space Y) : CountableKNetwork (X × Y) := by
  have hq : CountableKNetwork (SeparationQuotient Y) :=
    of_isInducing KolmogorovQuotient.isInducing_mkSection
  obtain ⟨B, hb, hB⟩ := h.out
  obtain ⟨C, hc, hC⟩ := hq.out
  have : CountableKNetwork (X × SeparationQuotient Y) :=
    ⟨⟨image2 Set.prod B C, hb.image2 hc _,
      hB.of_rectangles_t2 hC fun _ hn _ hm ↦ mem_image2_of_mem hn hm⟩⟩
  exact of_isInducing (IsInducing.id.prodMap SeparationQuotient.isInducing_mk)

private theorem sigma_product [T2Space Y]
    (h : SigmaLocallyFiniteKNetwork X) (k : SigmaLocallyFiniteKNetwork Y) :
    SigmaLocallyFiniteKNetwork (X × Y) := by
  obtain ⟨B, hB, hb⟩ := h.out
  obtain ⟨C, hC, hc⟩ := k.out
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  refine ⟨⟨fun n ↦ range (R n.unpair.1 n.unpair.2), hB.of_rectangles_t2 hC ?_, ?_⟩⟩
  · intro b hb' c hc'
    obtain ⟨i, hi⟩ := mem_iUnion.mp hb'
    obtain ⟨j, hj⟩ := mem_iUnion.mp hc'
    refine mem_iUnion.mpr ⟨Nat.pair i j, ?_⟩
    rw [Nat.unpair_pair]
    exact ⟨(⟨b, hi⟩, ⟨c, hj⟩), rfl⟩
  intro n
  apply LocallyFinite.on_range
  rintro ⟨x, y⟩
  obtain ⟨V, hv, hfv⟩ := hb n.unpair.1 x
  obtain ⟨W, hw, hfw⟩ := hc n.unpair.2 y
  refine ⟨V ×ˢ W, prod_mem_nhds hv hw, (hfv.prod hfw).subset ?_⟩
  rintro p ⟨z, hz, hzu⟩
  exact ⟨⟨z.1, hz.1, hzu.1⟩, ⟨z.2, hz.2, hzu.2⟩⟩

/-- σ-locally finite k-networks pass to products when one factor is R₁. -/
public theorem SigmaLocallyFiniteKNetwork.product_of_r1 (h : SigmaLocallyFiniteKNetwork X)
    (k : SigmaLocallyFiniteKNetwork Y) (hr : R1Space Y) : SigmaLocallyFiniteKNetwork (X × Y) := by
  have hq : SigmaLocallyFiniteKNetwork (SeparationQuotient Y) :=
    of_isInducing KolmogorovQuotient.isInducing_mkSection
  have := sigma_product h hq
  exact of_isInducing (IsInducing.id.prodMap SeparationQuotient.isInducing_mk)

end TopologyByExample
