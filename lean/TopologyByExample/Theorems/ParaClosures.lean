/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Spaces.BranchingChains
import all TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.T1CoreCompactCopies
import all TopologyByExample.Spaces.T1CoreCompactCopies
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces

/-!
# Obstructions to paracompactness from specializations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- In a paracompact space the closure of each point is compact. -/
theorem compact_point_closure_of_paracompact {X : Type*} [TopologicalSpace X]
    [ParacompactSpace X] (x : X) : IsCompact (closure ({x} : Set X)) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  let K := closure ({x} : Set X)
  let W (i : ι) := U i ∪ Kᶜ
  obtain ⟨a,ha⟩ := mem_iUnion.mp (hc (subset_closure (mem_singleton x)))
  have hw : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases h : y ∈ K
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hc h)
      exact mem_iUnion.mpr ⟨i,.inl hi⟩
    exact mem_iUnion.mpr ⟨a,.inr h⟩
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement W
    (fun i ↦ (ho i).union isClosed_closure.isOpen_compl) hw
  obtain ⟨B,hb,hfin⟩ := hf x
  refine ⟨hfin.toFinset,fun y hy ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv y
  have hx : x ∈ V i := specLE_iff_forall_isOpen.mp hy _ (hvo i) hi
  have hn : (V i ∩ B).Nonempty := ⟨x,hx,mem_of_mem_nhds hb⟩
  exact mem_iUnion₂.mpr ⟨i,by simpa using hn,(hs i hi).resolve_right fun h ↦ h hy⟩

/-- A point closure in the Hofmann–Lawson space extends to arbitrarily large
heights below one. -/
theorem HofmannLawsonSpace.not_paracompactSpace : ¬ParacompactSpace HofmannLawsonSpace := by
  intro h
  obtain ⟨p⟩ := (inferInstance : Nonempty HofmannLawsonSpace)
  have hk := compact_point_closure_of_paracompact p
  obtain ⟨q,hq,he,hm⟩ := exists_max_fibre_of_isCompact hk
    ⟨p,subset_closure (mem_singleton _),rfl⟩
  obtain ⟨z,hz,_,he'⟩ := exists_matching_lowerOpenUnit p.val.1.val
    q.val.2.val.property.1.le q.val.2.val.property.2 le_rfl
  let y : HofmannLawsonSpace := ⟨(p.val.1,z),he'⟩
  have hy : SpecLE y p := specLE_iff.mpr ⟨rfl,(specLE_iff.mp hq).2.trans hz.le⟩
  exact hz.not_ge (hm y hy rfl)

namespace CopiesCoherence

open OpenProblems.Solutions.TbeOp4888

/-- Projecting a locally finite open refinement through the copies gives
a locally finite open refinement downstairs. -/
theorem paracompact_of_copies {X : Type} [TopologicalSpace X] [ParacompactSpace (Copies X)] :
    ParacompactSpace X := by
  classical
  let p := (Copies.base : Copies X → X)
  have hp : IsOpenQuotientMap p := isOpenQuotientMap_base
  constructor
  intro ι U ho hc
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement (fun i ↦ p ⁻¹' U i)
    (fun i ↦ (ho i).preimage hp.continuous) (by rw [← preimage_iUnion,hc,preimage_univ])
  refine ⟨ι,fun i ↦ p '' V i,fun i ↦ hp.isOpenMap _ (hvo i),?_,?_,
    fun i ↦ ⟨i,image_subset_iff.mpr (hs i)⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hv (⟨x,0⟩ : Copies X)
    exact mem_iUnion.mpr ⟨i,_,hi,rfl⟩
  intro x
  obtain ⟨B,hb,hfin⟩ := hf ⟨x,0⟩
  obtain ⟨_,⟨A,ha,F,hF,rfl⟩,hx,hb'⟩ := cylinder_basis.mem_nhds_iff.mp hb
  refine ⟨A,ha.mem_nhds hx.1,hfin.subset ?_⟩
  rintro i ⟨_,⟨y,hy,rfl⟩,hA⟩
  obtain ⟨_,⟨W,_,G,hG,rfl⟩,hyw,hw⟩ := cylinder_basis.mem_nhds_iff.mp
    ((hvo i).mem_nhds hy)
  obtain ⟨n,hn⟩ := ((hF.union hG).image Copies.index).exists_notMem
  exact ⟨⟨y.base,n⟩,hw ⟨hyw.1,fun h ↦ hn ⟨_,.inr h,rfl⟩⟩,
    hb' ⟨hA,fun h ↦ hn ⟨_,.inl h,rfl⟩⟩⟩

/-- The copies are not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_paracompactSpace paracompact_of_copies

end CopiesCoherence

namespace BranchingChains

open Point

/-- Any neighbourhood meets infinitely many members of a refinement
separating the bottom points. -/
theorem not_paracompactSpace : ¬ ParacompactSpace Point := by
  intro h
  let U (s : Finset ℕ) := {x | ∀ t, x = pt t 0 → t = s}
  have ho (s) : IsOpen (U s) := by
    refine ⟨fun a ha b hab ↦ ?_, fun t _ ↦ ⟨1,by simp [U]⟩⟩
    rintro t rfl
    cases a with
    | tip _ => exact hab.elim
    | pt u n =>
      obtain ⟨rfl,hn⟩ := hab
      exact ha _ (congrArg (pt u) (Nat.eq_zero_of_le_zero hn))
  have hc : (⋃ s, U s) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨index x,?_⟩
    rintro s rfl
    rfl
  obtain ⟨V,hvo,hv,hf,hs⟩ := precise_refinement U ho hc
  obtain ⟨W,hw,hfin⟩ := hf (tip ∅)
  obtain ⟨B,hb,hbo,hx⟩ := mem_nhds_iff.mp hw
  obtain ⟨t,ht,n,hn⟩ := spread hbo ⟨_,hx⟩ _ hfin
  obtain ⟨s,hv'⟩ := iUnion_eq_univ_iff.mp hv (pt t 0)
  obtain rfl := hs s hv' t rfl
  exact ht ⟨_,(hvo _).1 _ hv' (pt t n) ⟨rfl,Nat.zero_le n⟩,hb hn⟩

end BranchingChains

end TopologyByExample
