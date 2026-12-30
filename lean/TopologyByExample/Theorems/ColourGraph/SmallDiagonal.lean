/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularKernels
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Closed discrete tests for the small diagonal

In a crowded Hausdorff P-space in which every nowhere dense set is
closed, thinning both projections gives the small diagonal property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

/-- A discrete set in a crowded T₁ space is nowhere dense. -/
theorem discrete_nowhere_dense [T1Space X] (h : ¬ HasIsolatedPoint X)
    {S : Set X} (hs : IsDiscrete S) : IsNowhereDense S := by
  refine not_nonempty_iff_eq_empty.mp ?_
  rintro ⟨x,hx⟩
  obtain ⟨a,ha,hm⟩ := mem_closure_iff.mp (interior_subset hx) _ isOpen_interior hx
  obtain ⟨V,hv,he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hs a hm
  have ha' : a ∈ V := (show a ∈ V ∩ S from he.symm.subset (mem_singleton a)).1
  have hh : V ∩ interior (closure S) = {a} := by
    refine subset_antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ⟨ha',ha⟩)
    by_contra hn
    obtain ⟨b,hb,hb'⟩ := mem_closure_iff.mp (interior_subset hy.2) _
      (hv.sdiff isClosed_singleton) ⟨hy.1,hn⟩
    exact hb.2 (he.subset ⟨hb.1,hb'⟩)
  exact h ⟨_,hh ▸ hv.inter isOpen_interior⟩

/-- Every uncountable subset of a Hausdorff P-space has an
uncountable discrete subset. -/
theorem uncountable_discrete [T2Space X] [PSpace X] {S : Set X} (hs : ¬ S.Countable) :
    ∃ T ⊆ S, ¬ T.Countable ∧ IsDiscrete T := by
  by_contra hn
  have : CountableSpread S := by
    refine ⟨fun T ht ↦ ?_⟩
    by_contra hc
    exact hn ⟨_,image_subset_iff.mpr (fun x _ ↦ x.property),
      fun hi ↦ hc (countable_of_injective_of_countable_image Subtype.val_injective.injOn hi),
      ht.image IsEmbedding.subtypeVal.isInducing⟩
  have : AlexandrovDiscrete S := alexandrov_of_r1_ccc_pSpace ccc_of_countableSpread
  exact hs (countable_coe_iff.mp (countable_univ_iff.mp (CountableSpread.out _ IsDiscrete.univ)))

private theorem discrete_product {S T : Set X} (hs : IsDiscrete S) (ht : IsDiscrete T) :
    IsDiscrete (S ×ˢ T) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro ⟨x,y⟩ ⟨hx,hy⟩
  obtain ⟨U,hu,he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hs x hx
  obtain ⟨V,hv,he'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp ht y hy
  refine ⟨_,hu.prod hv,?_⟩
  ext ⟨u,v⟩
  exact ⟨fun ⟨⟨a,b⟩,c,d⟩ ↦ Prod.ext (he.subset ⟨a,c⟩) (he'.subset ⟨b,d⟩),
    fun h ↦ by
      obtain ⟨rfl,rfl⟩ := Prod.mk.inj (show (u,v) = (x,y) from h)
      exact ⟨⟨(he.symm.subset (mem_singleton _)).1,(he'.symm.subset (mem_singleton _)).1⟩,hx,hy⟩⟩

/-- Thin an uncountable family to one with closed discrete projection. -/
private theorem select_discrete [T2Space X] [PSpace X] (hd : NodecSpace X)
    (hi : ¬ HasIsolatedPoint X) {Z : Type*} (f : Z → X) {S : Set Z} (hs : ¬ S.Countable) :
    ∃ T ⊆ S, ¬ T.Countable ∧ IsDiscrete (f '' T) ∧ IsClosed (f '' T) := by
  by_cases hc : (f '' S).Countable
  · have h : IsDiscrete (f '' S) := by
      refine isDiscrete_iff_forall_subset_exists_isOpen.mpr fun B hb ↦ ?_
      exact ⟨_,(PSpace.isClosed_of_countable (hc.mono
        (sdiff_subset : (f '' S) \ B ⊆ f '' S))).isOpen_compl,by grind⟩
    exact ⟨S,Subset.rfl,hs,h,PSpace.isClosed_of_countable hc⟩
  obtain ⟨T,ht,hu,hdis⟩ := uncountable_discrete hc
  have he : f '' (S ∩ f ⁻¹' T) = T := by rw [image_inter_preimage,inter_eq_right.mpr ht]
  refine ⟨_,inter_subset_left,fun h ↦ hu (he ▸ h.image f),?_,?_⟩
  · rwa [he]
  rw [he]
  exact hd _ (discrete_nowhere_dense hi hdis)

/-- A crowded Hausdorff P-space in which all nowhere dense sets are
closed has a small diagonal. -/
theorem small_diagonal_of_nodec [T2Space X] [PSpace X] (hd : NodecSpace X)
    (hi : ¬ HasIsolatedPoint X) : SmallDiagonal X := by
  refine SmallDiagonal.iff_on.mpr fun S hs hu ↦ ?_
  obtain ⟨T,ht,hu',hdt,hct⟩ := select_discrete hd hi Prod.fst hu
  obtain ⟨R,hr,hu'',hdr,hcr⟩ := select_discrete hd hi Prod.snd hu'
  have hc : IsClosed R :=
    isClosed_of_subset_discrete_closed (t := (Prod.fst '' T) ×ˢ (Prod.snd '' R))
      (fun p hp ↦ ⟨mem_image_of_mem _ (hr hp),mem_image_of_mem _ hp⟩)
      (discrete_product hdt hdr) (hct.prod hcr)
  exact ⟨_,hr.trans ht,hu'',hc.closure_eq.subset.trans (hr.trans (ht.trans hs))⟩

end TopologyByExample.ColourGraph
