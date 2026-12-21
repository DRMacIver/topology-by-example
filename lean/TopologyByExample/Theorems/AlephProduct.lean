/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Products of aleph-spaces

On regular spaces the rectangles of two k-networks form a k-network.
Intersect a compact set with small closed neighbourhoods and apply the factor
networks to the two compact projections of each piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In regular spaces any family containing the rectangles of two k-networks
is itself a k-network. -/
theorem IsKNetwork.of_rectangles [RegularSpace X] [RegularSpace Y]
    {B : Set (Set X)} {C : Set (Set Y)} {D : Set (Set (X × Y))}
    (hB : IsKNetwork B) (hC : IsKNetwork C)
    (hD : ∀ b ∈ B, ∀ c ∈ C, b ×ˢ c ∈ D) : IsKNetwork D := by
  intro K hK U ho hU
  let P := fun A : Set (X × Y) ↦ ∃ F ⊆ D, F.Finite ∧ A ⊆ ⋃₀ F ∧ ⋃₀ F ⊆ U
  refine hK.induction_on (p := P) ⟨∅, empty_subset _, finite_empty, empty_subset _, by simp⟩
    ?_ ?_ ?_
  · rintro _ _ h ⟨F, hf, hfin, hs, hu⟩
    exact ⟨F, hf, hfin, h.trans hs, hu⟩
  · rintro _ _ ⟨F, hf, hfin, hs, hu⟩ ⟨G, hg, hgin, ht, hv⟩
    refine ⟨F ∪ G, union_subset hf hg, hfin.union hgin, ?_⟩
    rw [sUnion_union]
    exact ⟨union_subset_union hs ht, union_subset hu hv⟩
  rintro ⟨x, y⟩ hxy
  obtain ⟨V, W, hv, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y (hU hxy)
  obtain ⟨L, hl, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    ((hv.prod hw).mem_nhds (show (x, y) ∈ V ×ˢ W from ⟨hx, hy⟩))
  have ht := hK.inter_right hc
  obtain ⟨F, hf, hfin, hfK, hfV⟩ := hB _ (ht.image continuous_fst) V hv
    (image_subset_iff.mpr fun _ h ↦ (hsub h.2).1)
  obtain ⟨G, hg, hgin, hgK, hgW⟩ := hC _ (ht.image continuous_snd) W hw
    (image_subset_iff.mpr fun _ h ↦ (hsub h.2).2)
  refine ⟨K ∩ L, Filter.inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hl),
    image2 Set.prod F G, ?_, hfin.image2 _ hgin, ?_, ?_⟩
  · rintro _ ⟨b, hb, c, hc', rfl⟩
    exact hD b (hf hb) c (hg hc')
  · intro z hz
    obtain ⟨b, hb, hzb⟩ := mem_sUnion.mp (hfK (mem_image_of_mem _ hz))
    obtain ⟨c, hc', hzc⟩ := mem_sUnion.mp (hgK (mem_image_of_mem _ hz))
    exact mem_sUnion.mpr ⟨_, mem_image2_of_mem hb hc', hzb, hzc⟩
  · apply sUnion_subset
    rintro _ ⟨b, hb, c, hc', rfl⟩
    exact (prod_mono ((subset_sUnion_of_mem hb).trans hfV)
      ((subset_sUnion_of_mem hc').trans hgW)).trans hs

/-- The rectangles can be grouped according to the two locally finite layers. -/
theorem Networks.Aleph.prod
    (h : (RegularSpace X ∧ T2Space X) ∧ SigmaLocallyFiniteKNetwork X)
    (k : (RegularSpace Y ∧ T2Space Y) ∧ SigmaLocallyFiniteKNetwork Y) :
    (RegularSpace (X × Y) ∧ T2Space (X × Y)) ∧ SigmaLocallyFiniteKNetwork (X × Y) := by
  obtain ⟨⟨hr, ht⟩, hn⟩ := h
  obtain ⟨⟨kr, kt⟩, kn⟩ := k
  obtain ⟨B, hB, hb⟩ := hn.out
  obtain ⟨C, hC, hc⟩ := kn.out
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  refine ⟨⟨inferInstance, inferInstance⟩, ⟨fun n ↦ range (R n.unpair.1 n.unpair.2),
    hB.of_rectangles hC ?_, ?_⟩⟩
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

end TopologyByExample
