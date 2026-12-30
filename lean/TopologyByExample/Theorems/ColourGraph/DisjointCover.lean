/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Precise disjoint refinements on open pieces

A partition refining a given cover can be regrouped by its labels,
restricted to smaller open sets and glued over disjoint open pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {X ι κ : Type*} [TopologicalSpace X] {U : ι → Set X} {S T : Set X}

/-- A disjoint open refinement of the given cover, covering exactly
the specified part of the space. -/
def PartitionOn (U : ι → Set X) (S : Set X) : Prop :=
  ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i ∩ S) ∧
    (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ S ⊆ ⋃ i, V i

namespace PartitionOn

/-- Regroup the partition by labels of the given cover. -/
theorem of_disjoint {V : κ → Set X} (ho : ∀ j, IsOpen (V j))
    (hd : Pairwise fun j k ↦ Disjoint (V j) (V k))
    (hr : ∀ j, ∃ i, V j ⊆ U i) : PartitionOn U (⋃ j, V j) := by
  choose a ha using hr
  let W (i : ι) := ⋃ j, ⋃ (_ : a j = i), V j
  refine ⟨W,fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _,
    fun i x hx ↦ ?_,fun i j hij ↦ disjoint_left.mpr fun x hx hx' ↦ ?_,fun x hx ↦ ?_⟩
  · obtain ⟨k,rfl,hk⟩ := mem_iUnion₂.mp hx
    exact ⟨ha k hk,mem_iUnion.mpr ⟨k,hk⟩⟩
  · obtain ⟨k,rfl,hk⟩ := mem_iUnion₂.mp hx
    obtain ⟨l,rfl,hl⟩ := mem_iUnion₂.mp hx'
    exact disjoint_left.mp (hd (fun h ↦ hij (congrArg a h))) hk hl
  obtain ⟨k,hk⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨a k,mem_iUnion₂.mpr ⟨k,rfl,hk⟩⟩

/-- An ultraparacompact space supplies a precise partition indexed by
any given cover. -/
theorem of_ultra [h : UltraparacompactSpace X] (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) : PartitionOn U univ := by
  obtain ⟨R,hr,hd⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  let V := fun j : R 0 ↦ j.val
  have he : ⋃ j, V j = univ := sUnion_eq_iUnion.symm.trans (hr 0).cover
  rw [← he]
  refine of_disjoint (V := V) (fun j ↦ (hr 0).isOpen _ j.property) ?_ ?_
  · intro i j hij
    exact disjoint_left.mpr fun x hx hy ↦ hij
      (Subtype.ext (hd x ⟨i.property,hx⟩ ⟨j.property,hy⟩))
  intro j
  obtain ⟨_,⟨i,rfl⟩,hs⟩ := (hr 0).refines _ j.property
  exact ⟨i,hs⟩

/-- Restrict a partition to an open set. -/
theorem inter (h : PartitionOn U S) (ho : IsOpen T) : PartitionOn U (S ∩ T) := by
  obtain ⟨V,hv,hs,hd,hc⟩ := h
  refine ⟨fun i ↦ V i ∩ T,fun i ↦ (hv i).inter ho,
    fun i x hx ↦ ⟨(hs i hx.1).1,(hs i hx.1).2,hx.2⟩,
    fun _ _ hne ↦ (hd hne).mono inter_subset_left inter_subset_left,fun x hx ↦ ?_⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hc hx.1)
  exact mem_iUnion.mpr ⟨i,hi,hx.2⟩

/-- Partitions on pairwise disjoint pieces combine to cover their union. -/
theorem iUnion {S : κ → Set X} (hd : Pairwise fun j k ↦ Disjoint (S j) (S k))
    (h : ∀ j, PartitionOn U (S j)) : PartitionOn U (⋃ j, S j) := by
  choose V ho hs hdis hc using h
  refine ⟨fun i ↦ ⋃ j, V j i,fun i ↦ isOpen_iUnion fun j ↦ ho j i,
    fun i x hx ↦ ?_,fun i i' hne ↦ disjoint_left.mpr fun x hx hx' ↦ ?_,fun x hx ↦ ?_⟩
  · obtain ⟨j,hj⟩ := mem_iUnion.mp hx
    exact ⟨(hs j i hj).1,mem_iUnion.mpr ⟨j,(hs j i hj).2⟩⟩
  · obtain ⟨j,hj⟩ := mem_iUnion.mp hx
    obtain ⟨k,hk⟩ := mem_iUnion.mp hx'
    rcases eq_or_ne j k with rfl | hne'
    · exact disjoint_left.mp (hdis j hne) hj hk
    exact disjoint_left.mp (hd hne') (hs j i hj).2 (hs k i' hk).2
  obtain ⟨j,hj⟩ := mem_iUnion.mp hx
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hc j hj)
  exact mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨j,hi⟩⟩

/-- Two disjoint pieces suffice when patching a partition around a
closed exceptional set. -/
theorem union (h : PartitionOn U S) (h' : PartitionOn U T) (hd : Disjoint S T) :
    PartitionOn U (S ∪ T) := by
  let F : Bool → Set X := fun b ↦ if b then S else T
  have he : (⋃ b, F b) = S ∪ T := by
    ext x
    simp only [mem_iUnion,mem_union]
    constructor
    · rintro ⟨(_ | _),hx⟩
      · exact Or.inr hx
      exact Or.inl hx
    rintro (hx | hx)
    · exact ⟨true,hx⟩
    exact ⟨false,hx⟩
  rw [← he]
  apply iUnion
  · rintro (_ | _) (_ | _) hne
    · exact (hne rfl).elim
    · exact hd.symm
    · exact hd
    exact (hne rfl).elim
  rintro (_ | _)
  · exact h'
  exact h

end PartitionOn

end TopologyByExample.ColourGraph
