/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Theorems.HomogeneousCutClosed
import all TopologyByExample.Theorems.CdhCutSides
public import TopologyByExample.Theorems.CdhCutOrder
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import TopologyByExample.Theorems.ExistingCharacterisations

/-!
# Homogeneous Polish cut-point spaces

By the Baire theorem, some pair of points has a set of separators with nonempty
interior. Homogeneity and closed connected hulls on each side of a cut propagate
this openness to every pair. This recovers the order argument without CDH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

open CdhCut

variable {X : Type*} [TopologicalSpace X]

private theorem no_separation {K : Set X} {p x y : X} (hk : IsPreconnected K)
    (hx : x ∈ K) (hy : y ∈ K) (hp : p ∉ K) : p ∉ separators x y := by
  rintro ⟨A, B, ha, hb, hd, hu, hxA, hyB⟩
  exact disjoint_left.mp hd (same_side ha hb hd hu hk hp hx hxA hy) hyB

private theorem reverse {a b : X} : separators a b ⊆ separators b a := by
  rintro _ ⟨A, B, ha, hb, hd, hu, hx, hy⟩
  exact ⟨_, _, hb, ha, hd.symm, (union_comm ..).trans hu, hy, hx⟩

section

variable [T1Space X] [SeparableSpace X] [HomogeneousSpace X] [CutPointSpace X] [Uncountable X]

private theorem sides {p x : X} (h : x ≠ p) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧ A ∪ B = {p}ᶜ ∧
      x ∈ A ∧ IsConnected A ∧ IsConnected B := by
  obtain ⟨A, B, ha, hb, hA, hB, hd, hu⟩ := HomogeneousCut.two_sides p
  rcases hu.symm.subset h with hx | hx
  · exact ⟨A, B, ha, hb, hd, hu, hx, hA, hB⟩
  exact ⟨B, A, hb, ha, hd.symm, (union_comm ..).trans hu, hx, hB, hA⟩

private theorem off_open (x y : X) :
    IsOpen ((separators x y)ᶜ ∩ ({x, y} : Set X)ᶜ) := by
  apply isOpen_iff_forall_mem_open.mpr
  intro p hp
  obtain ⟨A, B, ha, hb, hd, hu, hx, hA, -⟩ := sides (show x ≠ p from
    fun h ↦ hp.2 (Or.inl h.symm))
  have hy : y ∈ A := (hu.symm.subset (show y ≠ p from fun h ↦ hp.2 (Or.inr h.symm))).resolve_right
    fun h ↦ hp.1 ⟨_, _, ha, hb, hd, hu, hx, h⟩
  obtain ⟨K, hc, hk, hxK, hyK, hpK⟩ := closed_hull HomogeneousCut.two_sides
    hA.isPreconnected hx hy (show p ∉ A from fun h ↦ hu.subset (Or.inl h) rfl)
  refine ⟨Kᶜ, ?_, hc.isOpen_compl, hpK⟩
  intro q hq
  refine ⟨no_separation hk hxK hyK hq, ?_⟩
  rintro (rfl | h)
  · exact hq hxK
  exact hq ((show q = y from h).symm ▸ hyK)

private theorem change_ends {p a b x y : X} {A B : Set X}
    (h : p ∈ interior (separators a b))
    (hA : IsConnected A) (hB : IsConnected B) (hpa : p ∉ A) (hpb : p ∉ B)
    (ha : a ∈ A) (hb : b ∈ B) (hx : x ∈ A) (hy : y ∈ B) :
    p ∈ interior (separators x y) := by
  obtain ⟨K, hc, hk, haK, hxK, hpK⟩ := closed_hull HomogeneousCut.two_sides
    hA.isPreconnected ha hx hpa
  obtain ⟨L, hd, hl, hbL, hyL, hpL⟩ := closed_hull HomogeneousCut.two_sides
    hB.isPreconnected hb hy hpb
  refine mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (Filter.inter_mem
    (mem_interior_iff_mem_nhds.mp h) (Filter.inter_mem (hc.isOpen_compl.mem_nhds hpK)
      (hd.isOpen_compl.mem_nhds hpL))) ?_)
  rintro q ⟨⟨U, V, hu, hv, hd', he, haU, hbV⟩, hqK, hqL⟩
  exact ⟨U, V, hu, hv, hd', he, same_side hu hv hd' he hk hqK haK haU hxK,
    same_side hv hu hd'.symm ((union_comm ..).trans he) hl hqL hbL hbV hyL⟩

variable [BaireSpace X]

private theorem interior_pair (p : X) : ∃ a b : X, p ∈ interior (separators a b) := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have : Countable D := hD.to_subtype
  let f (i : D × D) := closure (separators (i.1 : X) i.2)
  have hcov : ⋃ i, f i = univ := by
    apply eq_univ_of_forall
    intro q
    obtain ⟨A, B, ha, hb, hA, hB, hd', hu⟩ := HomogeneousCut.two_sides q
    obtain ⟨a, haA, haD⟩ := hd.inter_open_nonempty _ ha hA.nonempty
    obtain ⟨b, hbB, hbD⟩ := hd.inter_open_nonempty _ hb hB.nonempty
    exact mem_iUnion.mpr ⟨(⟨a, haD⟩, ⟨b, hbD⟩), subset_closure
      (show q ∈ separators a b from ⟨A, B, ha, hb, hd', hu, haA, hbB⟩)⟩
  obtain ⟨i, z, hz⟩ := nonempty_interior_of_iUnion_of_closed (f := f)
    (fun _ ↦ isClosed_closure) hcov
  let a := (i.1 : X)
  let b := (i.2 : X)
  have hc : closure (separators a b) ⊆ separators a b ∪ {a, b} := by
    apply closure_minimal subset_union_left
    rw [← isOpen_compl_iff, compl_union]
    exact off_open a b
  let V := interior (f i) \ {a, b}
  have hv : IsOpen V := isOpen_interior.sdiff ((finite_singleton b).insert a).isClosed
  obtain ⟨q, hq, A, B, _, _, _, hu, hA, hB⟩ :=
    mem_closure_iff.mp (show z ∈ closure (separators a b) from interior_subset hz)
      _ isOpen_interior hz
  have hqV : q ∈ V := ⟨hq, by
    rintro (rfl | h)
    · exact hu.subset (Or.inl hA) rfl
    exact hu.subset (Or.inr hB) (Eq.symm h)⟩
  obtain ⟨g, rfl⟩ := HomogeneousSpace.out q p
  refine ⟨g a, g b, mem_interior_iff_mem_nhds.mpr
    (Filter.mem_of_superset ((g.isOpenMap _ hv).mem_nhds (mem_image_of_mem g hqV)) ?_)⟩
  rintro _ ⟨r, hr, rfl⟩
  exact map_separator g ((hc (interior_subset hr.1)).resolve_right hr.2)

private theorem stable (x y : X) : IsOpen (separators x y) := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  obtain ⟨a, b, h⟩ := interior_pair p
  obtain ⟨U, V, hu, hv, hd, he, hx, hy⟩ := hp
  obtain ⟨A, B, ha, hb, hdis, heq, hxA, hA, hB⟩ :=
    sides (show x ≠ p from he.subset (Or.inl hx))
  have hpA : p ∉ A := fun H ↦ heq.subset (Or.inl H) rfl
  have hpB : p ∉ B := fun H ↦ heq.subset (Or.inr H) rfl
  have hyB : y ∈ B := (heq.symm.subset (he.subset (Or.inr hy))).resolve_left
    fun hyA ↦ disjoint_left.mp hd (same_side hu hv hd he hA.isPreconnected hpA hxA hx hyA) hy
  obtain ⟨C, D, hc, hf, hd', he', hac, hbd⟩ := interior_subset h
  have ha' := heq.symm.subset (he'.subset (Or.inl hac))
  have hb' := heq.symm.subset (he'.subset (Or.inr hbd))
  apply mem_interior_iff_mem_nhds.mp
  rcases ha' with haA | haB
  · have hbB := hb'.resolve_left fun hbA ↦ disjoint_left.mp hd'
      (same_side hc hf hd' he' hA.isPreconnected hpA haA hac hbA) hbd
    exact change_ends h hA hB hpA hpB haA hbB hxA hyB
  have hbA := hb'.resolve_right fun hbB ↦ disjoint_left.mp hd'
    (same_side hc hf hd' he' hB.isPreconnected hpB haB hac hbB) hbd
  exact change_ends (interior_mono reverse h) hA hB hpA hpB hbA haB hxA hyB

private theorem between {x y : X} (hxy : x ≠ y) : (separators x y).Nonempty := by
  obtain ⟨A, B, ha, hb, hd, he, hx, -, ⟨⟨b, hbB⟩, -⟩⟩ := sides hxy
  have hy : y ∈ separators x b := ⟨A, B, ha, hb, hd, he, hx, hbB⟩
  have hcl : y ∈ closure A := by
    by_contra hn
    have hsub : closure A ⊆ A := by
      intro z hz
      have hzy : z ≠ y := fun h ↦ hn (h ▸ hz)
      exact (he.symm.subset hzy).resolve_right
        (fun hzB ↦ disjoint_left.mp (hd.closure_left hb) hz hzB)
    have hall := IsClopen.eq_univ ⟨isClosed_of_closure_subset hsub, ha⟩ ⟨x, hx⟩
    exact hn (subset_closure (hall.symm ▸ mem_univ y : y ∈ A))
  obtain ⟨q, ⟨U, V, hu, hv, hd', he', hxU, hbV⟩, hq⟩ :=
    mem_closure_iff.mp hcl _ (stable x b) hy
  have hq' : q ∉ insert y B := fun H ↦ H.elim
    (fun h ↦ he.subset (Or.inl hq) h) (disjoint_left.mp hd hq)
  have hyV := same_side hv hu hd'.symm ((union_comm ..).trans he')
    (closed_side ha hb hd he).2 hq' (mem_insert_of_mem _ hbB) hbV (mem_insert _ _)
  exact ⟨q, U, V, hu, hv, hd', he', hxU, hyV⟩

end

/-- Every homogeneous Polish space with a cut point is homeomorphic to the real line. -/
public theorem real_of_cutPoint [IsCompletelyMetrizableSpace X] [SeparableSpace X]
    [HomogeneousSpace X] [HasCutPoint X] : Nonempty (X ≃ₜ ℝ) := by
  have : CutPointSpace X := HasCutPoint.cutPointSpace
  have hn : ¬Subsingleton X := fun _ ↦
    (CutPointSpace.cut (Classical.arbitrary X)) (Set.Subsingleton.isPreconnected
      Set.subsingleton_of_subsingleton)
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  have : Uncountable X := by
    apply not_countable_iff.mp
    intro h
    obtain ⟨x, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
      (f := fun x : X ↦ {x}) (fun _ ↦ isClosed_singleton)
      (eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨z, rfl⟩)
    exact not_isOpen_singleton x (by
      have he : interior ({x} : Set X) = {x} := subset_antisymm interior_subset
        (singleton_subset_iff.mpr ((show y = x from interior_subset hy) ▸ hy))
      exact interior_eq_iff_isOpen.mp he)
  obtain ⟨o, hr, -⟩ := PolishSpaces.linearOrder_openRays_of_two_sides
    (HomogeneousCut.two_sides (X := X)) (not_mutual_branch_of_separators
      between fun x y ↦ ⟨stable x y, off_open x y⟩)
  exact Characterisations.connected_separable_lots_homogeneous_nontrivial
    ⟨o, PolishSpaces.orderTopology_of_connected_rays hr⟩ hn

end TopologyByExample.HomogeneousCut
