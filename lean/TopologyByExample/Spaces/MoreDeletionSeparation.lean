/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionBasic
public import TopologyByExample.Spaces.DeletionExtremal
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# An obstruction to collectionwise Hausdorffness

In a large open region of a countably tight space, pick a countable
subset accumulating at a further point. The refinement makes their
union closed discrete but cannot separate them by disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

variable {X : Type} [TopologicalSpace X]

private theorem closure_in_large [CountablyTightSpace X]
    {W : Set X} (h : ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable)
    (hw : IsOpen W) {x : X} (hx : x ∈ W) :
    ∃ C ⊆ W \ {x}, C.Countable ∧ x ∈ closure C := by
  apply CountablyTightSpace.out
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  by_contra hn
  refine h _ (hw.inter ho) inter_subset_left ⟨x, hx, hu⟩ ((countable_singleton x).mono ?_)
  exact fun y hy ↦ by_contra fun he ↦ hn ⟨y, hy.2, hy.1, he⟩

/-- Disjointness in the refinement forces disjointness of the corresponding
old neighbourhoods inside a region with no small open sets. -/
private theorem old_disjoint {W : Set X} (hw : IsOpen W)
    (h : ∀ V : Set X, IsOpen V → V ⊆ W → V.Nonempty → ¬V.Countable)
    {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    {A B : Set (CountableDeletion X)} (ha : (out ⁻¹' U \ A).Countable)
    (hb : (out ⁻¹' V \ B).Countable) (hd : Disjoint A B) :
    Disjoint (W ∩ U) V := by
  refine disjoint_left.mpr fun y hy hy' ↦ h ((W ∩ U) ∩ V) ((hw.inter hu).inter hv)
    (fun _ h ↦ h.1.1) ⟨y, hy, hy'⟩ ?_
  apply ((ha.union hb).image out).mono
  intro z hz
  refine ⟨mk z, ?_, rfl⟩
  by_cases hm : mk z ∈ A
  · exact Or.inr ⟨hz.2, disjoint_left.mp hd hm⟩
  exact Or.inl ⟨hz.1.2, hm⟩

/-- The obstruction needs countable tightness, even without any separability. -/
theorem not_collectionwiseHausdorff [CountablyTightSpace X] (h : HasLargeOpen X) :
    ¬ CollectionwiseHausdorffSpace (CountableDeletion X) := by
  intro hc
  obtain ⟨W, hw, ⟨x, hx⟩, hh⟩ := h
  obtain ⟨C, hs, hC, hm⟩ := closure_in_large hh hw hx
  let D := mk '' insert x C
  have hd : D.Countable := (hC.insert x).image _
  obtain ⟨U, ho, hu, hp⟩ := hc.expand D (isClosedOfCountable hd) (discrete_countable hd)
  choose V hv hy he using fun i ↦ near_open (ho i) (hu i)
  let i : D := ⟨mk x, mem_image_of_mem _ (mem_insert _ _)⟩
  obtain ⟨y, h₁, h₂⟩ := mem_closure_iff.mp hm _ (hv i) (hy i)
  let j : D := ⟨mk y, mem_image_of_mem _ (mem_insert_of_mem _ h₂)⟩
  have hn : i ≠ j := fun h ↦ (hs h₂).2 (show y = x from congrArg Subtype.val h.symm)
  exact disjoint_left.mp (old_disjoint hw hh (hv i) (hv j) (he i) (he j) (hp hn))
    ⟨(hs h₂).1, h₁⟩ (hy j)

end TopologyByExample.CountableDeletion
