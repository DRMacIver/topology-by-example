/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KnasterQuotient
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.Consolidated.Dimension

/-!
# Quotient fans with noncompact labels

Closedness of the collapse lifts closure points to the product. A countable
neighbourhood base in the fan then lets us use countable tightness of the labels.
Away from the collapsed fibre the quotient is a product, which detects meagreness
and places a necessary condition on complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.KnasterQuotient

open KnasterKuratowski

local notation "K" => KnasterKuratowskiFan

variable {X : Type*} [TopologicalSpace X]

private theorem closed_fibre : IsClosed (fibre X) := isClosed_singleton.preimage continuous_snd

private theorem product_lindelof [SigmaCompactSpace X] : LindelofSpace (X × K) := by
  have : LindelofSpace (K × X) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  have h := isLindelof_univ.image (Homeomorph.prodComm K X).continuous
  rw [image_univ, (Homeomorph.prodComm K X).surjective.range_eq] at h
  exact ⟨h⟩

/-- Lindelöfness of the product follows from the σ-compact factor. -/
theorem lindelof_sigma [SigmaCompactSpace X] : LindelofSpace (Space X) := by
  have := product_lindelof (X := X)
  infer_instance

/-- Regular Hausdorff σ-compact labels yield a normal quotient. -/
theorem normal_sigma [SigmaCompactSpace X] [RegularSpace X] [T2Space X] :
    NormalSpace (Space X) := by
  have := product_lindelof (X := X)
  exact Collapse.normalSpace closed_fibre

/-- Closed singletons and the closed fibre give closed quotient points. -/
theorem t1 [T1Space X] : T1Space (Space X) := Collapse.t1Space closed_fibre

private theorem not_discrete_puncture : ¬DiscreteTopology P := by
  intro h
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  let b : P := Classical.arbitrary P
  have ho := (isClosed_singleton (x := apexPt)).isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap
    {b} (isOpen_discrete _)
  rw [image_singleton] at ho
  have he := (show IsClopen {b.val} from ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
  exact b.property (show b.val = apexPt from
    (show apexPt ∈ ({b.val} : Set K) by rw [he]; trivial : apexPt = b.val).symm)

/-- The product off the tip forces perfectly normal labels by Katětov's theorem. -/
theorem perfect_of_completelyNormal (h : CompletelyNormalSpace (Space X)) :
    PerfectlyNormalSpace X := by
  by_contra hn
  exact not_completelyNormalSpace_prod_of_firstCountable hn not_discrete_puncture
    puncture.isEmbedding.isInducing.completelyNormalSpace

private theorem nowhereDense_tip :
    IsNowhereDense (Collapse.mk (fibre X) '' fibre X) := by
  rw [(Collapse.isClosedMap_mk closed_fibre _ closed_fibre).isNowhereDense_iff]
  refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
  obtain ⟨⟨x,z⟩, hz, rfl⟩ := interior_subset hy
  change z = apexPt at hz
  subst z
  let q := Collapse.mk (fibre X)
  let f (u : K) := q (x,u)
  have hf : Continuous f := Collapse.continuous_mk.comp (continuous_const.prodMk continuous_id)
  have he : f ⁻¹' interior (q '' fibre X) = {apexPt} := by
    refine Subset.antisymm (fun u hu ↦ ?_) (singleton_subset_iff.mpr hy)
    obtain ⟨v, hv, he⟩ := interior_subset (show q (x,u) ∈ interior (q '' fibre X) from hu)
    exact (show (x,u) ∈ fibre X from Collapse.mem_of_mk_eq_mk_of_mem he.symm hv)
  have : PreconnectedSpace K := KnasterKuratowskiFan.preconnectedSpace
  have ho : IsOpen ({apexPt} : Set K) := he ▸ isOpen_interior.preimage hf
  have hall := (show IsClopen {apexPt} from ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
  exact KnasterDowkerBouquet.kBase_ne_kApex
    (show KnasterDowkerBouquet.kBase ∈ ({apexPt} : Set K) by rw [hall]; trivial)

/-- The open product is meagre and the tip is nowhere dense. -/
theorem meagre (h : IsMeagre (univ : Set X)) : IsMeagre (univ : Set (Space X)) := by
  have hm : IsMeagre (univ : Set (X × P)) := by
    simpa only [preimage_univ] using h.preimage_of_isOpenMap
      (continuous_fst (Y := P)) isOpenMap_fst
  refine ((puncture.isEmbedding.isInducing.isMeagre_image hm).union
    nowhereDense_tip.isMeagre).mono fun y _ ↦ ?_
  obtain ⟨⟨x,z⟩,rfl⟩ := Collapse.surjective_mk y
  by_cases hz : z = apexPt
  · exact Or.inr ⟨(x,z), hz, rfl⟩
  exact Or.inl ⟨(x,⟨z,hz⟩), trivial, rfl⟩

/-- Countably many projected closure witnesses suffice, one per basic fan neighbourhood. -/
theorem tight_general [CountablyTightSpace X] : CountablyTightSpace (Space X) := by
  refine ⟨fun s y hy ↦ ?_⟩
  let q := Collapse.mk (fibre X)
  have he : q '' (q ⁻¹' s) = s := image_preimage_eq s Collapse.surjective_mk
  obtain ⟨⟨x,z⟩,hz,rfl⟩ := (Collapse.isClosedMap_mk closed_fibre).closure_image_subset
    (q ⁻¹' s) (show y ∈ closure (q '' (q ⁻¹' s)) by rwa [he])
  obtain ⟨V,hv,hb⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  let A (n : ℕ) := {u : X | ∃ t ∈ V n, q (u,t) ∈ s}
  have ha (n) : x ∈ closure (A n) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨⟨u,t⟩,h,h'⟩ := mem_closure_iff.mp hz (U ×ˢ V n) (ho.prod (hv n).2)
      ⟨hu,(hv n).1⟩
    exact ⟨u,h.1,t,h.2,h'⟩
  choose B hB hc hx using fun n ↦ CountablyTightSpace.out _ _ (ha n)
  choose t ht hs using fun n (u : B n) ↦ show ∃ t ∈ V n, q (u.val,t) ∈ s from hB n u.property
  let W := ⋃ n, range fun u : B n ↦ (u.val, t n u)
  have hw : W.Countable := countable_iUnion fun n ↦ by
    have := (hc n).to_subtype
    exact countable_range _
  refine ⟨q '' W, ?_, hw.image _, image_closure_subset_closure_image
    Collapse.continuous_mk (mem_image_of_mem q ?_)⟩
  · rintro _ ⟨p,hp,rfl⟩
    obtain ⟨n,u,rfl⟩ := mem_iUnion.mp hp
    exact hs n u
  · refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨L,hl,R,hr,hsub⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨n,_,hn⟩ := hb.toHasBasis.mem_iff.mp hr
    obtain ⟨u,hu,hb'⟩ := mem_closure_iff_nhds.mp (hx n) _ hl
    let a : B n := ⟨u,hb'⟩
    exact ⟨_, hsub (mk_mem_prod hu (hn (ht n a))), mem_iUnion.mpr ⟨n,a,rfl⟩⟩

end TopologyByExample.KnasterQuotient
