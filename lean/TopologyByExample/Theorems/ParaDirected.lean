/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Compactness obstructions from intersecting open and closed sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A paracompact hyperconnected space is compact. -/
theorem compactSpace_of_paracompact_hyperconnected [ParacompactSpace X]
    [PreirreducibleSpace X] : CompactSpace X :=
  have : CountablyCompactSpace X :=
    countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Upper rays in the real line meet. -/
theorem RealScottSpace.preirreducibleSpace : PreirreducibleSpace RealScottSpace := by
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  exact ⟨⟨max x.val y.val⟩,trivial,
    specLE_iff_forall_isOpen.mp (specLE_iff.mpr (le_max_left _ _)) U hu hx,
    specLE_iff_forall_isOpen.mp (specLE_iff.mpr (le_max_right _ _)) V hv hy⟩

/-- The smaller real lies in both point closures. -/
theorem RealScottSpace.ultraconnectedSpace : UltraconnectedSpace RealScottSpace :=
  ⟨fun x y ↦ ⟨⟨min x.val y.val⟩,specLE_iff.mpr (min_le_left _ _),
    specLE_iff.mpr (min_le_right _ _)⟩⟩

/-- Upper rays in the integers meet. -/
theorem RightOrderIntegers.preirreducibleSpace : PreirreducibleSpace RightOrderIntegers := by
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  obtain ⟨z,hz⟩ := Topology.IsUpper.inter_nonempty_of_isOpen hu hv ⟨x,hx⟩ ⟨y,hy⟩
  exact ⟨z,trivial,hz⟩

/-- The smaller integer lies in both point closures. -/
theorem RightOrderIntegers.ultraconnectedSpace : UltraconnectedSpace RightOrderIntegers := by
  constructor
  intro x y
  exact ⟨min x y, specializes_iff_mem_closure.mp
    (Topology.IsUpper.specializes_iff.mpr (min_le_left _ _)),
    specializes_iff_mem_closure.mp (Topology.IsUpper.specializes_iff.mpr (min_le_right _ _))⟩

namespace Spaces.RationalIntervalsUpperSetSpace

/-- Every pair of intervals admits a common enlargement. -/
theorem preirreducibleSpace : PreirreducibleSpace Interval := by
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  let z : Interval := ⟨min x.l y.l,max x.r y.r,
    lt_of_le_of_lt (min_le_left _ _) (x.lt.trans_le (le_max_left _ _))⟩
  exact ⟨z,trivial,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu
      (show x ≤ z from ⟨min_le_left _ _,le_max_left _ _⟩) hx,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv
      (show y ≤ z from ⟨min_le_right _ _,le_max_right _ _⟩) hy⟩

end Spaces.RationalIntervalsUpperSetSpace

/-- Every nonempty Scott open contains a tail of the maximal points. -/
theorem JohnstoneDcpoSpace.preirreducibleSpace : PreirreducibleSpace JohnstoneDcpoSpace := by
  have tail (U : Set JohnstoneDcpoSpace) (h : IsOpen U) (x : JohnstoneDcpoSpace) (hx : x ∈ U) :
      ∃ n : ℕ, ∀ m ≥ n, (⟨m,⊤⟩ : JohnstoneDcpoSpace) ∈ U := by
    obtain ⟨n,hn⟩ := h.2 x.m (h.1 x hx _ (.inl ⟨rfl,le_top⟩))
    exact ⟨n,fun m hm ↦ h.1 _ (hn n le_rfl) _ (.inr ⟨rfl,n,rfl,hm⟩)⟩
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  obtain ⟨m,hm⟩ := tail U hu x hx
  obtain ⟨n,hn⟩ := tail V hv y hy
  exact ⟨⟨max m n,⊤⟩,trivial,hm _ (le_max_left _ _),hn _ (le_max_right _ _)⟩

open OpenProblems.Solutions.TbeOp0427
open UncountableJohnstone in
/-- The tail argument applies also to the ordinal columns. -/
theorem OpenProblemFrontierSpaces.UncountableJohnstoneDcpo.preirreducibleSpace :
    PreirreducibleSpace OpenProblemFrontierSpaces.UncountableJohnstoneDcpo := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  apply (Homeomorph.preirreducibleSpace_iff homeomorphVal).mpr
  have tail (U : Set UncountableJohnstone) (h : IsOpen U) (x : UncountableJohnstone)
      (hx : x ∈ U) : ∃ n : OmegaOne, ∀ m ≥ n, top m ∈ U := by
    have ht : ∃ i, top i ∈ U := by
      cases x with
      | fin i j => exact ⟨i,h.1 _ hx _ (.inl rfl)⟩
      | top i => exact ⟨i,hx⟩
    obtain ⟨i,hi⟩ := ht
    obtain ⟨j,hj⟩ := exists_fin_mem_of_top_mem h hi
    exact ⟨j,fun _ hle ↦ h.1 _ hj _ (.inr hle)⟩
  constructor
  rintro U V hu hv ⟨x,_,hx⟩ ⟨y,_,hy⟩
  obtain ⟨m,hm⟩ := tail U hu x hx
  obtain ⟨n,hn⟩ := tail V hv y hy
  exact ⟨top (max m n),trivial,hm _ (le_max_left _ _),hn _ (le_max_right _ _)⟩

namespace SmythPowerdomain

/-- Finite unions witness common specializations in the upper Vietoris topology. -/
theorem ultraconnectedSpace : UltraconnectedSpace (SmythPowerdomain X) := by
  constructor
  intro K L
  let J : SmythPowerdomain X := ⟨K.val ∪ L.val,K.nonempty.mono subset_union_left,
    K.isCompact.union L.isCompact,K.isSaturated.union L.isSaturated⟩
  exact ⟨J,specLE_iff.mpr subset_union_left,specLE_iff.mpr subset_union_right⟩

/-- The Smyth powerdomain is compact precisely when the original space is compact. -/
theorem compactSpace_iff : CompactSpace (SmythPowerdomain X) ↔ CompactSpace X := by
  constructor
  · intro h
    have he : (⋃ K ∈ (univ : Set (SmythPowerdomain X)), K.val) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      let K : SmythPowerdomain X := ⟨saturation {x},⟨x,subset_saturation _ (mem_singleton _)⟩,
        isCompact_saturation_singleton x,isSaturated_saturation _⟩
      exact mem_iUnion₂.mpr ⟨K,trivial,subset_saturation _ (mem_singleton x)⟩
    exact ⟨he ▸ isCompact_biUnion_val isCompact_univ⟩
  · intro h
    refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
    rcases isEmpty_or_nonempty X with he|he
    · refine ⟨∅,fun K _ ↦ ?_⟩
      exact isEmptyElim K.nonempty.some
    let K : SmythPowerdomain X := ⟨univ,univ_nonempty,isCompact_univ,
      subset_univ _ |>.antisymm (subset_saturation _)⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hc (mem_univ K))
    exact ⟨{i},fun L _ ↦ mem_iUnion₂.mpr ⟨i,Finset.mem_singleton_self i,
      specLE_iff_forall_isOpen.mp (specLE_iff.mpr (show L.val ⊆ K.val from subset_univ _))
        _ (ho i) hi⟩⟩

end SmythPowerdomain
end TopologyByExample
