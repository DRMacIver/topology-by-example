/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Second category in products with locally compact Hausdorff spaces

For each dense open subset of the product, refine the current disjoint family of open sets
in the second factor to one with dense union. Label each new open set with a compact set of
nonempty interior in the first factor so that their rectangle lies in the prescribed dense
open set, nesting the labels at successive levels. Choose a point in all the dense unions,
then intersect the corresponding nested compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace CategoryProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private structure Level (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  patches : Set (Set Y)
  op : ∀ V ∈ patches, IsOpen V
  pair : patches.PairwiseDisjoint id
  dense : Dense (⋃₀ patches)
  label : patches → Set X
  compact : ∀ V, IsCompact (label V)
  large : ∀ V, (interior (label V)).Nonempty

private def Below (d e : Level X Y) (U : Set (X × Y)) : Prop :=
  ∀ V : e.patches, e.label V ×ˢ (V : Set Y) ⊆ U ∧
    ∀ W : d.patches, ((V : Set Y) ∩ W.val).Nonempty → e.label V ⊆ d.label W

variable [LocallyCompactSpace X]

private theorem step (d : Level X Y) {U : Set (X × Y)} (hu : IsOpen U) (hd : Dense U) :
    ∃ e, Below d e U := by
  let G : Set (Set Y) := {V | IsOpen V ∧ V.Nonempty ∧ ∃ K : Set X, IsCompact K ∧
    (interior K).Nonempty ∧ K ×ˢ V ⊆ U ∧
    ∀ W : d.patches, (V ∩ W.val).Nonempty → K ⊆ d.label W}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set Y) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ h ↦ (hc h).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ h ↦ (hc h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  choose k hk hne hh using fun V : D ↦ (hD.prop.1 V.property).2.2
  refine ⟨⟨D, fun _ h ↦ (hD.prop.1 h).1, hD.prop.2, ?_, k, hk, hne⟩, hh⟩
  refine dense_iff_inter_open.mpr fun O ho hOn ↦ ?_
  obtain ⟨y, hy, hy'⟩ := d.dense.inter_open_nonempty O ho hOn
  obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp hy'
  let P : d.patches := ⟨W, hw⟩
  obtain ⟨⟨x, z⟩, ⟨hx, hz⟩, hU⟩ := hd.inter_open_nonempty
    (interior (d.label P) ×ˢ (O ∩ W)) (isOpen_interior.prod (ho.inter (d.op W hw)))
    ((d.large P).prod ⟨y, hy, hyw⟩)
  obtain ⟨A, B, ha, hxa, hb, hzb, hab⟩ := mem_nhds_prod_iff'.mp (hu.mem_nhds hU)
  obtain ⟨K, hc, hi, hsub⟩ := exists_compact_subset (ha.inter isOpen_interior)
    (x := x) ⟨hxa, hx⟩
  let V := B ∩ (O ∩ W)
  have hv : V ∈ G := by
    refine ⟨hb.inter (ho.inter (d.op W hw)), ⟨z, hzb, hz⟩, K, hc, ⟨x, hi⟩,
      fun p hp ↦ hab ⟨(hsub hp.1).1, hp.2.1⟩, ?_⟩
    rintro Q ⟨t, ht, htq⟩
    have he : P = Q := Subtype.ext (by
      by_contra hn
      exact disjoint_left.mp (d.pair hw Q.property hn) ht.2.2 htq)
    rw [← he]
    exact fun _ h ↦ interior_subset (hsub h).2
  by_contra h
  have hdis : ∀ T ∈ D, Disjoint V T := fun T hT ↦ disjoint_left.mpr fun t ht htT ↦
    h ⟨t, ht.2.1, mem_sUnion.mpr ⟨T, hT, htT⟩⟩
  have hi : insert V D ⊆ G ∧ (insert V D).PairwiseDisjoint id :=
    ⟨insert_subset hv hD.prop.1, hD.prop.2.insert fun T h _ ↦ hdis T h⟩
  exact hv.2.1.ne_empty (disjoint_self.mp (hdis V (hD.2 hi (subset_insert _ _) (mem_insert V D))))

private theorem nonempty [T2Space X] [Nonempty X] (hy : ¬IsMeagre (univ : Set Y))
    (U : ℕ → Set (X × Y)) (ho : ∀ n, IsOpen (U n)) (hd : ∀ n, Dense (U n)) :
    (⋂ n, U n).Nonempty := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨K, hc, hi, _⟩ := exists_compact_subset isOpen_univ (mem_univ a)
  let first : Level X Y :=
    ⟨{univ}, by simp, by simp, by simp, fun _ ↦ K,
      fun _ ↦ hc, fun _ ↦ ⟨a, hi⟩⟩
  choose next hnext using fun n (d : Level X Y) ↦ step d (ho n) (hd n)
  let d : ℕ → Level X Y := Nat.rec first next
  have hs (n : ℕ) : Below (d n) (d (n + 1)) (U n) := hnext n (d n)
  have hr : (⋂ n, ⋃₀ (d n).patches) ∈ residual Y :=
    countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (isOpen_sUnion (d n).op) (d n).dense
  have hne : (⋂ n, ⋃₀ (d n).patches).Nonempty := by
    by_contra hn
    exact hy (mem_of_superset hr fun y h ↦ (hn ⟨y, h⟩).elim)
  obtain ⟨y, hy'⟩ := hne
  choose v hv hyv using fun n ↦ mem_sUnion.mp (mem_iInter.mp hy' n)
  let p (n : ℕ) : (d n).patches := ⟨v n, hv n⟩
  let k (n : ℕ) := (d n).label (p n)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed k
    (fun n ↦ (hs n (p (n + 1))).2 (p n) ⟨y, hyv _, hyv _⟩)
    (fun n ↦ ((d n).large (p n)).mono interior_subset) ((d 0).compact _)
    (fun n ↦ ((d n).compact _).isClosed)
  exact ⟨(x, y), mem_iInter.mpr fun n ↦
    (hs n (p (n + 1))).1 ⟨mem_iInter.mp hx (n + 1), hyv _⟩⟩

end CategoryProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nonempty locally compact Hausdorff left factor preserves second category. -/
theorem not_isMeagre_univ_prod_of_locallyCompact_left [Nonempty X] [LocallyCompactSpace X]
    [T2Space X] (hy : ¬IsMeagre (univ : Set Y)) : ¬IsMeagre (univ : Set (X × Y)) := by
  intro hm
  obtain ⟨S, ho, hd, hc, hs⟩ := mem_residual_iff.mp hm
  obtain ⟨f, hf⟩ := (Set.countable_iff_exists_surjective
    (show (insert univ S).Nonempty from ⟨_, mem_insert _ _⟩)).mp (hc.insert _)
  have h (n : ℕ) : IsOpen (f n).val ∧ Dense (f n).val := by
    rcases mem_insert_iff.mp (f n).property with hu | hu
    · rw [hu]
      exact ⟨isOpen_univ, dense_univ⟩
    exact ⟨ho _ hu, hd _ hu⟩
  obtain ⟨p, hp⟩ := CategoryProduct.nonempty hy (fun n ↦ (f n).val)
    (fun n ↦ (h n).1) (fun n ↦ (h n).2)
  refine hs (a := p) (mem_sInter.mpr ?_) (mem_univ _)
  intro t ht
  obtain ⟨n, hn⟩ := hf ⟨t, mem_insert_of_mem _ ht⟩
  simpa [hn] using mem_iInter.mp hp n

/-- A nonempty locally compact Hausdorff right factor preserves second category. -/
theorem not_isMeagre_univ_prod_of_locallyCompact_right [Nonempty Y] [LocallyCompactSpace Y]
    [T2Space Y] (hx : ¬IsMeagre (univ : Set X)) : ¬IsMeagre (univ : Set (X × Y)) := by
  intro hm
  apply not_isMeagre_univ_prod_of_locallyCompact_left (X := Y) hx
  have h := (Homeomorph.prodComm X Y).isInducing.isMeagre_image hm
  rwa [image_univ, (Homeomorph.prodComm X Y).surjective.range_eq] at h

end TopologyByExample
