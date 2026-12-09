/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCoverOfRefinement
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Basic.Finite.Sum

/-!
# Merging members of tree covers

Elementary facts about spaces in which every finite open cover is refined by a tree
cover (`HasTreeCovers`); none of them is claimed as new.

* `hasTreeCovers_of_homeomorph`: the property passes along homeomorphisms.
* `exists_treeCover_unique_mem` (merge lemma): if a point `p` lies in two members of a tree cover,
  replacing those two adjacent members by their union gives a tree cover in which `p` lies in
  exactly one member. Contracting an edge of a tree gives a tree.

The combinatorial core is stated for families of sets without topology: merging two meeting
members of a family whose nerve is a tree (`isTree_nerveGraph_mergeFam`), and joining two such
families that meet in exactly one pair of members (`isTree_nerveGraph_sumElim`). In both cases the
new nerve is connected and has at most one edge fewer than vertices, so it is a tree. The joining
lemma is used for the one-point gluing lemma `hasTreeCovers_union` (`TreeCoverGluing`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

/-! ### Homeomorphisms -/

/-- Having tree covers is invariant under homeomorphism. -/
theorem hasTreeCovers_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : HasTreeCovers X) : HasTreeCovers Y := by
  intro n W hWo hWc
  obtain ⟨ι, hι, G, U, hT, hR⟩ := h n (fun i ↦ e ⁻¹' W i)
    (fun i ↦ (hWo i).preimage e.continuous) (by rw [← preimage_iUnion, hWc, preimage_univ])
  refine ⟨ι, hι, G, fun j ↦ e.symm ⁻¹' U j,
    hT.preimage e.symm.continuous e.symm.surjective, fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  refine ⟨i, fun y hy ↦ ?_⟩
  simpa using hi hy

/-! ### Combinatorics of nerves -/

section Comb

variable {X : Type*} {ι : Type*}

/-- No three members with distinct indices meet. -/
def NoTripleMeets (U : ι → Set X) : Prop :=
  ∀ i j k, i ≠ j → j ≠ k → i ≠ k → U i ∩ U j ∩ U k = ∅

/-- The graph of a tree cover is the nerve graph of the cover. -/
theorem eq_nerveGraph_of_isTreeCover [TopologicalSpace X] {G : SimpleGraph ι} {U : ι → Set X}
    (h : IsTreeCover G U) : G = nerveGraph U := by
  ext i j
  exact ⟨fun hij ↦ ⟨hij.ne, (h.adj_iff i j hij.ne).mp hij⟩,
    fun hij ↦ (h.adj_iff i j hij.1).mpr hij.2⟩

/-- A family of open nonempty sets covering the space, with no triple meets and whose nerve
graph is a tree, is a tree cover for its nerve graph. -/
theorem isTreeCover_nerveGraph [TopologicalSpace X] {U : ι → Set X}
    (hT : (nerveGraph U).IsTree) (ho : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty)
    (hc : ⋃ i, U i = univ) (h3 : NoTripleMeets U) : IsTreeCover (nerveGraph U) U :=
  ⟨hT, ho, hne, hc, fun _ _ hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, h3⟩

/-- The nerve graph of the images of a family under an injective map is the nerve graph of the
family. -/
theorem nerveGraph_image {Y : Type*} {f : X → Y} (hf : Function.Injective f) (U : ι → Set X) :
    nerveGraph (fun i ↦ f '' U i) = nerveGraph U := by
  ext i j
  change (_ ∧ _) ↔ (_ ∧ _)
  rw [← image_inter hf, image_nonempty]

/-- Images under an injective map of a family with no triple meets have no triple meets. -/
theorem noTripleMeets_image {Y : Type*} {f : X → Y} (hf : Function.Injective f) {U : ι → Set X}
    (h : NoTripleMeets U) : NoTripleMeets (fun i ↦ f '' U i) := by
  intro i j k hij hjk hik
  simp only [← image_inter hf, h i j k hij hjk hik, image_empty]

variable [DecidableEq ι] {a b : ι}

/-- The map of index sets collapsing `b` onto `a`. -/
def mergeMap (hab : a ≠ b) (i : ι) : {i // i ≠ b} :=
  if h : i = b then ⟨a, hab⟩ else ⟨i, h⟩

/-- The family obtained by replacing the members `U a` and `U b` by their union, indexed by the
indices other than `b`. -/
def mergeFam (U : ι → Set X) (hab : a ≠ b) (k : {i // i ≠ b}) : Set X :=
  {x | ∃ i, mergeMap hab i = k ∧ x ∈ U i}

/-- `mergeMap` fixes every index other than `b`. -/
theorem mergeMap_of_ne (hab : a ≠ b) {i : ι} (h : i ≠ b) : mergeMap hab i = ⟨i, h⟩ := by
  simp [mergeMap, h]

/-- `mergeMap` sends `b` to `a`. -/
theorem mergeMap_right (hab : a ≠ b) : mergeMap hab b = ⟨a, hab⟩ := by
  simp [mergeMap]

/-- `mergeMap` restricts to the identity on the indices other than `b`. -/
theorem mergeMap_val (hab : a ≠ b) (k : {i // i ≠ b}) : mergeMap hab k.val = k := by
  simp [mergeMap, k.property]

/-- Each old member lies in the new member at its image index. -/
theorem subset_mergeFam (U : ι → Set X) (hab : a ≠ b) (i : ι) :
    U i ⊆ mergeFam U hab (mergeMap hab i) :=
  fun _ hx ↦ ⟨i, rfl, hx⟩

/-- The merged family: `U a ∪ U b` at `a`, and `U k` at every other index `k ≠ b`. -/
theorem mergeFam_eq (U : ι → Set X) (hab : a ≠ b) (k : {i // i ≠ b}) :
    mergeFam U hab k = if k.val = a then U a ∪ U b else U k.val := by
  ext x
  split_ifs with hk
  · constructor
    · rintro ⟨i, hi, hx⟩
      by_cases hib : i = b
      · subst hib
        exact Or.inr hx
      · rw [mergeMap_of_ne hab hib] at hi
        rw [← hk, ← hi]
        exact Or.inl hx
    · rintro (hx | hx)
      · exact ⟨a, (mergeMap_of_ne hab hab).trans (Subtype.ext hk.symm), hx⟩
      · exact ⟨b, (mergeMap_right hab).trans (Subtype.ext hk.symm), hx⟩
  · constructor
    · rintro ⟨i, hi, hx⟩
      by_cases hib : i = b
      · subst hib
        rw [mergeMap_right] at hi
        exact absurd (congrArg Subtype.val hi).symm hk
      · rw [mergeMap_of_ne hab hib] at hi
        rw [← hi]
        exact hx
    · exact fun hx ↦ ⟨k.val, mergeMap_val hab k, hx⟩

/-- Merging does not change the union of the family. -/
theorem iUnion_mergeFam (U : ι → Set X) (hab : a ≠ b) :
    ⋃ k, mergeFam U hab k = ⋃ i, U i := by
  ext x
  simp only [mem_iUnion]
  exact ⟨fun ⟨_, i, _, hx⟩ ↦ ⟨i, hx⟩, fun ⟨i, hx⟩ ↦ ⟨_, subset_mergeFam U hab i hx⟩⟩

/-- Merging a family of nonempty sets gives nonempty sets. -/
theorem mergeFam_nonempty {U : ι → Set X} (hab : a ≠ b) (hne : ∀ i, (U i).Nonempty)
    (k : {i // i ≠ b}) : (mergeFam U hab k).Nonempty :=
  (hne k.val).mono fun _ hx ↦ ⟨k.val, mergeMap_val hab k, hx⟩

/-- Merging preserves the absence of triple meets. -/
theorem noTripleMeets_mergeFam {U : ι → Set X} (hab : a ≠ b) (h3 : NoTripleMeets U) :
    NoTripleMeets (mergeFam U hab) := by
  intro x y z hxy hyz hxz
  refine eq_empty_of_forall_notMem fun t ⟨⟨⟨i, hi, hti⟩, ⟨j, hj, htj⟩⟩, ⟨k, hk, htk⟩⟩ ↦ ?_
  subst hi hj hk
  have h := h3 i j k (fun h ↦ hxy (congrArg _ h)) (fun h ↦ hyz (congrArg _ h))
    (fun h ↦ hxz (congrArg _ h))
  exact (eq_empty_iff_forall_notMem.mp h) t ⟨⟨hti, htj⟩, htk⟩

/-- Merging two meeting members of a family whose nerve graph is a finite tree gives a family
whose nerve graph is a tree (the contraction of the edge between them). -/
theorem isTree_nerveGraph_mergeFam [Finite ι] {U : ι → Set X} (hT : (nerveGraph U).IsTree)
    (hab : a ≠ b) (hm : (U a ∩ U b).Nonempty) : (nerveGraph (mergeFam U hab)).IsTree := by
  set G := nerveGraph U
  set G' := nerveGraph (mergeFam U hab)
  have hstep : ∀ i j, G.Adj i j → G'.Reachable (mergeMap hab i) (mergeMap hab j) := by
    intro i j hij
    by_cases he : mergeMap hab i = mergeMap hab j
    · rw [he]
    · obtain ⟨x, hxi, hxj⟩ := hij.2
      exact SimpleGraph.Adj.reachable
        ⟨he, x, subset_mergeFam U hab i hxi, subset_mergeFam U hab j hxj⟩
  have hwalk : ∀ i j (_ : G.Walk i j), G'.Reachable (mergeMap hab i) (mergeMap hab j) := by
    intro i j w
    induction w with
    | nil => rfl
    | cons h _ ih => exact (hstep _ _ h).trans ih
  have hconn : G'.Connected := by
    have : Nonempty {i // i ≠ b} := ⟨⟨a, hab⟩⟩
    refine SimpleGraph.Connected.mk fun x y ↦ ?_
    obtain ⟨w⟩ := hT.connected.preconnected x.val y.val
    simpa only [mergeMap_val] using hwalk _ _ w
  have hab' : mergeMap hab a = mergeMap hab b := by
    rw [mergeMap_right, mergeMap_of_ne hab hab]
  have hsub : G'.edgeSet ⊆ Sym2.map (mergeMap hab) '' (G.edgeSet \ {s(a, b)}) := by
    intro e he
    induction e using Sym2.ind with
    | _ x y =>
      obtain ⟨hxy, z, ⟨i, hi, hzi⟩, ⟨j, hj, hzj⟩⟩ := he
      have hij : i ≠ j := by
        rintro rfl
        exact hxy (hi.symm.trans hj)
      refine ⟨s(i, j), ⟨⟨hij, z, hzi, hzj⟩, fun hs ↦ hxy ?_⟩, by simp [hi, hj]⟩
      rw [← hi, ← hj]
      rcases Sym2.eq_iff.mp (mem_singleton_iff.mp hs) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hab'
      · exact hab'.symm
  have h1 : G'.edgeSet.ncard ≤ G.edgeSet.ncard - 1 :=
    calc G'.edgeSet.ncard ≤ (Sym2.map (mergeMap hab) '' (G.edgeSet \ {s(a, b)})).ncard :=
          ncard_le_ncard hsub
      _ ≤ (G.edgeSet \ {s(a, b)}).ncard := ncard_image_le
      _ = G.edgeSet.ncard - 1 :=
          ncard_sdiff_singleton_of_mem (show s(a, b) ∈ G.edgeSet from ⟨hab, hm⟩)
  have h2 := hT.ncard_edgeSet_add_one
  have h3 := hconn.card_vert_le_card_edgeSet_add_one
  have h4 : Nat.card {i // i ≠ b} + 1 = Nat.card ι := by
    have := ncard_add_ncard_compl ({b} : Set ι)
    rw [ncard_singleton] at this
    rw [show Nat.card {i // i ≠ b} = ({b}ᶜ : Set ι).ncard from Nat.card_coe_set_eq ({b}ᶜ : Set ι)]
    omega
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨hconn, ?_⟩
  have h5 : 0 < Nat.card {i // i ≠ b} := by
    have : Nonempty {i // i ≠ b} := ⟨⟨a, hab⟩⟩
    exact Nat.card_pos
  rw [Nat.card_coe_set_eq] at h3 ⊢
  clear_value G G'
  omega

end Comb

section Join

variable {X : Type*} {ι κ : Type*}

/-- Two families with tree nerve graphs, meeting only in one pair of members (and there), join to
a family whose nerve graph is a tree. -/
theorem isTree_nerveGraph_sumElim [Finite ι] [Finite κ] {U : ι → Set X} {V : κ → Set X}
    (hU : (nerveGraph U).IsTree) (hV : (nerveGraph V).IsTree) {a : ι} {b : κ}
    (hab : (U a ∩ V b).Nonempty) (hcross : ∀ i j, (U i ∩ V j).Nonempty → i = a ∧ j = b) :
    (nerveGraph (Sum.elim U V)).IsTree := by
  set G := nerveGraph (Sum.elim U V)
  have hle : (nerveGraph U ⊕g nerveGraph V) ⊔ SimpleGraph.edge (.inl a) (.inr b) ≤ G := by
    intro x y hxy
    rw [SimpleGraph.sup_adj] at hxy
    rcases hxy with h | h
    · rcases x with x | x <;> rcases y with y | y
      · have h' := SimpleGraph.sum_adj_inl.mp h
        exact ⟨fun he ↦ h'.1 (Sum.inl_injective he), h'.2⟩
      · simp at h
      · simp at h
      · have h' := SimpleGraph.sum_adj_inr.mp h
        exact ⟨fun he ↦ h'.1 (Sum.inr_injective he), h'.2⟩
    · rw [SimpleGraph.edge_adj] at h
      obtain ⟨⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, hne⟩ := h
      · exact ⟨hne, hab⟩
      · refine ⟨hne, ?_⟩
        change (V b ∩ U a).Nonempty
        rw [inter_comm]
        exact hab
  have hconn : G.Connected := (hU.connected.sum_sup_edge hV.connected).mono hle
  have hsub : G.edgeSet ⊆ (Sym2.map Sum.inl '' (nerveGraph U).edgeSet ∪
      Sym2.map Sum.inr '' (nerveGraph V).edgeSet) ∪ {s(.inl a, .inr b)} := by
    intro e he
    induction e using Sym2.ind with
    | _ x y =>
      obtain ⟨hxy, hn⟩ := he
      rcases x with x | x <;> rcases y with y | y
      · exact Or.inl (Or.inl ⟨s(x, y), ⟨fun h ↦ hxy (congrArg Sum.inl h), hn⟩, rfl⟩)
      · obtain ⟨rfl, rfl⟩ := hcross x y hn
        exact Or.inr rfl
      · obtain ⟨rfl, rfl⟩ := hcross y x (by rw [inter_comm]; exact hn)
        exact Or.inr Sym2.eq_swap
      · exact Or.inl (Or.inr ⟨s(x, y), ⟨fun h ↦ hxy (congrArg Sum.inr h), hn⟩, rfl⟩)
  have h1 : G.edgeSet.ncard ≤ (nerveGraph U).edgeSet.ncard + (nerveGraph V).edgeSet.ncard + 1 :=
    calc G.edgeSet.ncard ≤ _ := ncard_le_ncard hsub
      _ ≤ _ := ncard_union_le _ _
      _ ≤ (Sym2.map Sum.inl '' (nerveGraph U).edgeSet).ncard +
          (Sym2.map Sum.inr '' (nerveGraph V).edgeSet).ncard + 1 := by
          rw [ncard_singleton]
          exact Nat.add_le_add_right (ncard_union_le _ _) 1
      _ ≤ _ := by
          gcongr
          · exact ncard_image_le
          · exact ncard_image_le
  have h2 := hU.ncard_edgeSet_add_one
  have h2' := hV.ncard_edgeSet_add_one
  have h3 := hconn.card_vert_le_card_edgeSet_add_one
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨hconn, ?_⟩
  rw [Nat.card_coe_set_eq] at h3 ⊢
  rw [Nat.card_sum] at h3 ⊢
  clear_value G
  omega

/-- Joining two families without triple meets, which meet only in one pair of members, gives a
family without triple meets. -/
theorem noTripleMeets_sumElim {U : ι → Set X} {V : κ → Set X} (hU : NoTripleMeets U)
    (hV : NoTripleMeets V) {a : ι} {b : κ}
    (hcross : ∀ i j, (U i ∩ V j).Nonempty → i = a ∧ j = b) :
    NoTripleMeets (Sum.elim U V) := by
  have hc : ∀ i j t, t ∈ U i → t ∈ V j → i = a ∧ j = b := fun i j t hi hj ↦
    hcross i j ⟨t, hi, hj⟩
  rintro (x | x) (y | y) (z | z) hxy hyz hxz <;>
    refine eq_empty_of_forall_notMem fun t ⟨⟨hx, hy⟩, hz⟩ ↦ ?_
  · exact (eq_empty_iff_forall_notMem.mp (hU x y z (fun h ↦ hxy (h ▸ rfl))
      (fun h ↦ hyz (h ▸ rfl)) (fun h ↦ hxz (h ▸ rfl)))) t ⟨⟨hx, hy⟩, hz⟩
  · exact hxy (by rw [(hc x z t hx hz).1, (hc y z t hy hz).1])
  · exact hxz (by rw [(hc x y t hx hy).1, (hc z y t hz hy).1])
  · exact hyz (by rw [(hc x y t hx hy).2, (hc x z t hx hz).2])
  · exact hyz (by rw [(hc y x t hy hx).1, (hc z x t hz hx).1])
  · exact hxz (by rw [(hc y x t hy hx).2, (hc y z t hy hz).2])
  · exact hxy (by rw [(hc z x t hz hx).2, (hc z y t hz hy).2])
  · exact (eq_empty_iff_forall_notMem.mp (hV x y z (fun h ↦ hxy (h ▸ rfl))
      (fun h ↦ hyz (h ▸ rfl)) (fun h ↦ hxz (h ▸ rfl)))) t ⟨⟨hx, hy⟩, hz⟩

end Join

/-! ### The merge lemma -/

/-- Merge lemma: if a point lies in two members of a tree cover, merging them gives a tree cover
in which the point lies in exactly one member; each new member is an old member or lies in the
union of the old members containing the point. -/
theorem exists_treeCover_unique_mem {X : Type*} [TopologicalSpace X] {ι : Type} [Finite ι]
    {G : SimpleGraph ι} {U : ι → Set X} (hU : IsTreeCover G U) (p : X) :
    ∃ (κ : Type) (_ : Fintype κ) (G' : SimpleGraph κ) (U' : κ → Set X), IsTreeCover G' U' ∧
      (∀ j, ∃ i, U' j ⊆ U i ∨ U' j ⊆ ⋃ i' ∈ {i' | p ∈ U i'}, U i') ∧ ∃! j, p ∈ U' j := by
  classical
  have := Fintype.ofFinite ι
  have hG := eq_nerveGraph_of_isTreeCover hU
  subst hG
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hU.iUnion_eq ▸ mem_univ p : p ∈ ⋃ i, U i)
  by_cases hb : ∃ b, b ≠ a ∧ p ∈ U b
  · obtain ⟨b, hba, hpb⟩ := hb
    have hab : a ≠ b := hba.symm
    refine ⟨{i // i ≠ b}, inferInstance, nerveGraph (mergeFam U hab), mergeFam U hab,
      isTreeCover_nerveGraph (isTree_nerveGraph_mergeFam hU.isTree hab ⟨p, ha, hpb⟩)
        (fun k ↦ ?_) (mergeFam_nonempty hab hU.nonempty)
        (by rw [iUnion_mergeFam, hU.iUnion_eq]) (noTripleMeets_mergeFam hab
          hU.inter_inter_eq_empty), fun k ↦ ?_, ⟨⟨a, hab⟩, ⟨a, mergeMap_of_ne hab hab, ha⟩, ?_⟩⟩
    · rw [mergeFam_eq]
      split_ifs
      · exact (hU.isOpen a).union (hU.isOpen b)
      · exact hU.isOpen _
    · rw [mergeFam_eq]
      split_ifs
      · exact ⟨a, Or.inr (union_subset (subset_biUnion_of_mem (u := U) ha)
          (subset_biUnion_of_mem (u := U) hpb))⟩
      · exact ⟨k.val, Or.inl subset_rfl⟩
    · rintro k ⟨i, rfl, hpi⟩
      by_cases hib : i = b
      · subst hib
        exact mergeMap_right hab
      by_cases hia : i = a
      · subst hia
        exact mergeMap_of_ne hab hab
      have h := hU.inter_inter_eq_empty a b i hab (Ne.symm hib) (Ne.symm hia)
      exact absurd h (Nonempty.ne_empty ⟨p, ⟨ha, hpb⟩, hpi⟩)
  · push Not at hb
    refine ⟨ι, ‹_›, nerveGraph U, U, hU, fun j ↦ ⟨j, Or.inl subset_rfl⟩, ⟨a, ha, fun b hpb ↦ ?_⟩⟩
    by_contra h
    exact hb b h hpb

end TopologyByExample.TreeLike
