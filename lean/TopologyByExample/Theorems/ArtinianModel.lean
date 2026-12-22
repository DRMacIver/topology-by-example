/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIdeals
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Finite families of directed open sets in an Artinian space

A finite family of nonempty ultraconnected open subspaces can be enlarged
so that every point lies in a least member. Minimise the open set generated
by points lacking such a member and use finite decomposition on a single
intersection to improve the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- A finite list of open sets can be tested for containment of an ultraconnected
subspace at a single point of that subspace. -/
theorem test_point {U : Set X} (hn : U.Nonempty) [UltraconnectedSpace U]
    {F : Set (Set X)} (hf : F.Finite) (ho : ∀ V ∈ F, IsOpen V) :
    ∃ x ∈ U, ∀ V ∈ F, x ∈ V → U ⊆ V := by
  let A := {V ∈ F | ¬ U ⊆ V}
  have : Finite A := (hf.subset (show A ⊆ F from fun _ h ↦ h.1)).to_subtype
  by_contra! he
  have hc (x : X) (hx : x ∈ U) : ∃ V : A, x ∈ V.val := by
    obtain ⟨V, hv, h, h'⟩ := he x hx
    exact ⟨⟨V, hv, h'⟩, h⟩
  obtain ⟨V, hv⟩ := subset_of_finite_cover hn (fun V : A ↦ ho _ V.property.1) hc
  exact V.property.2 hv

private def labels (F : Set (Set X)) (x : X) : Set (Set X) := {U ∈ F | x ∈ U}

private def lacks (F : Set (Set X)) : Set X :=
  {x | ¬ ∃ U ∈ labels F x, ∀ V ∈ labels F x, U ⊆ V}

private def chart (U : Set X) : Prop := IsOpen U ∧ U.Nonempty ∧ UltraconnectedSpace U

omit [TopologicalSpace X] in
private theorem unchanged {F : Set (Set X)} {U : Set X} {x : X}
    (hx : x ∉ U) (h : x ∈ lacks (insert U F)) : x ∈ lacks F := by
  have he : labels (insert U F) x = labels F x := by
    ext V
    constructor
    · rintro ⟨(rfl | hv), h'⟩
      · exact (hx h').elim
      · exact ⟨hv, h'⟩
    · exact fun hv ↦ ⟨mem_insert_of_mem _ hv.1, hv.2⟩
  simp only [lacks, mem_ofPred_eq, he] at h ⊢
  exact h

private theorem decreases [ArtinianSpace X] {F : Set (Set X)} (hf : F.Finite)
    (ho : ∀ U ∈ F, chart U) (h : (lacks F).Nonempty) :
    ∃ U : Set X, chart U ∧ nhdsKer (lacks (insert U F)) ⊂ nhdsKer (lacks F) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have ht : (labels F '' lacks F).Finite :=
    hf.powerset.subset fun _ ⟨_, _, heq⟩ ↦ heq ▸ show labels F _ ⊆ F from fun _ hv ↦ hv.1
  obtain ⟨_, ⟨p, hp, rfl⟩, hmin⟩ := ht.exists_minimal (h.image (labels F))
  let K := ⋂₀ labels F p
  have hk : IsOpen K := isOpen_sInter fun _ hv ↦ (ho _ hv.1).1
  obtain ⟨G, hg, hg', he⟩ := finite_union_ultraconnected (⟨K, hk⟩ : Opens X)
  change ⋃₀ G = K at he
  have hpk : p ∈ K := mem_sInter.mpr fun _ hv ↦ hv.2
  obtain ⟨W, hw, hpw⟩ := mem_sUnion.mp (he.ge hpk)
  obtain ⟨U, hwu, hu⟩ := hg.exists_le_maximal hw
  have hpu : p ∈ U := hwu hpw
  have huk : U ⊆ K := (subset_sUnion_of_mem hu.1).trans he.le
  obtain ⟨_, hn, huc⟩ := hg' U hu.1
  obtain ⟨x, hx, hx'⟩ := test_point hn (hf.union hg)
    (fun V hv ↦ hv.elim (fun h ↦ (ho V h).1) (fun h ↦ (hg' V h).1))
  have hxp : labels F x = labels F p :=
    Subset.antisymm (fun V hv ↦ ⟨hv.1, hx' V (Or.inl hv.1) hv.2 hpu⟩)
      (fun V hv ↦ ⟨hv.1, mem_sInter.mp (huk hx) V hv⟩)
  have hxb : x ∈ lacks F := by
    simp only [lacks, mem_ofPred_eq, hxp] at hp ⊢
    exact hp
  refine ⟨U, hg' U hu.1, nhdsKer_minimal (fun y hy ↦ ?_) isOpen_nhdsKer, fun hrev ↦ ?_⟩
  · by_cases hyu : y ∈ U
    · obtain ⟨z, hyz, hxz⟩ := UltraconnectedSpace.exists_specializes (⟨y, hyu⟩ : U) ⟨x, hx⟩
      have heq : labels F z.val = labels F p := by
        refine Subset.antisymm (fun V hv ↦ ?_) (fun V hv ↦ ⟨hv.1,
          mem_sInter.mp (huk z.property) V hv⟩)
        exact hxp.le ⟨hv.1, ((subtype_specializes_iff _ _).mp hxz).mem_open
          (ho V hv.1).1 hv.2⟩
      have hb : z.val ∈ lacks F := by
        simp only [lacks, mem_ofPred_eq, heq] at hp ⊢
        exact hp
      exact mem_nhdsKer_iff_specializes.mpr ⟨z.val, hb, (subtype_specializes_iff _ _).mp hyz⟩
    exact subset_nhdsKer (unchanged hyu hy)
  obtain ⟨y, hy, hxy⟩ := mem_nhdsKer_iff_specializes.mp (hrev (subset_nhdsKer hxb))
  have hle : labels F y ⊆ labels F p :=
    fun V hv ↦ hxp.le ⟨hv.1, hxy.mem_open (ho V hv.1).1 hv.2⟩
  have hyu : y ∈ U := by
    by_contra hn
    have hge : labels F p ⊆ labels F y := hmin ⟨y, unchanged hn hy, rfl⟩ hle
    have hyk : y ∈ K := mem_sInter.mpr fun V hv ↦ (hge hv).2
    obtain ⟨V, hv, hyv⟩ := mem_sUnion.mp (he.ge hyk)
    exact hn (hu.2 hv (hx' V (Or.inr hv) (hxy.mem_open (hg' V hv).1 hyv)) hyv)
  refine hy ⟨U, ⟨mem_insert _ _, hyu⟩, fun V hv ↦ ?_⟩
  rcases hv with ⟨(rfl | hv), hyv⟩
  · exact Subset.rfl
  exact huk.trans (sInter_subset_of_mem (hle ⟨hv, hyv⟩))

/-- Any finite family of nonempty ultraconnected open sets can be enlarged
to a finite family of such sets in which every point has a least neighbourhood. -/
theorem enlarge_directed_family [h : ArtinianSpace X] {A : Set (Set X)} (ha : A.Finite)
    (ho : ∀ U ∈ A, IsOpen U ∧ U.Nonempty ∧ UltraconnectedSpace U) :
    ∃ F : Set (Set X), F.Finite ∧ A ⊆ F ∧
      (∀ U ∈ F, IsOpen U ∧ U.Nonempty ∧ UltraconnectedSpace U) ∧
      ∀ x : X, ∃ U ∈ F, x ∈ U ∧ ∀ V ∈ F, x ∈ V → U ⊆ V := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  let B (F : Set (Set X)) : Opens X := ⟨nhdsKer (lacks F), isOpen_nhdsKer⟩
  obtain ⟨_, ⟨F, ⟨hf, has, hgood⟩, rfl⟩, hmin⟩ := h.exists_minimal
    (B '' {F | F.Finite ∧ A ⊆ F ∧ ∀ U ∈ F, chart U}) ⟨_, A, ⟨ha, Subset.rfl, ho⟩, rfl⟩
  refine ⟨F, hf, has, hgood, fun x ↦ ?_⟩
  by_contra! hn
  have hx : x ∈ lacks F := by
    rintro ⟨U, hu, hl⟩
    obtain ⟨V, hv, hxv, hns⟩ := hn U hu.1 hu.2
    exact hns (hl _ ⟨hv, hxv⟩)
  obtain ⟨U, hu, hlt⟩ := decreases hf hgood ⟨x, hx⟩
  exact hlt.2 (hmin ⟨insert U F, ⟨hf.insert _, has.trans (subset_insert _ _),
    forall_mem_insert.mpr ⟨hu, hgood⟩⟩, rfl⟩ hlt.1)

end TopologyByExample.ArtinianSpace
