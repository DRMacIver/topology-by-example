/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTorus.Transfers
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.GridProperties

/-!
# A countable paracompactness test at a missing height

A surviving point above the same label as a missing point defeats a
countable cover. Every neighbourhood of the survivor has closure
containing all points on nearby full sections.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A countable open cover in a countably paracompact space covers the closure
of some neighbourhood of each point by finitely many members. -/
theorem closure_finitely_covered [CountablyParacompactSpace X] {κ : Type v} [Countable κ]
    (U : κ → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (x : X) :
    ∃ N : Set X, IsOpen N ∧ x ∈ N ∧ ∃ J : Set κ, J.Finite ∧ closure N ⊆ ⋃ i ∈ J, U i := by
  obtain ⟨V, vo, vc, vl, vr⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range _) (forall_mem_range.mpr ho) (by rwa [sUnion_range])
  have h (v : V) : ∃ i, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := vr v.val v.property
    exact ⟨i, hi⟩
  choose f hf using h
  obtain ⟨W, hw, hfin⟩ := vl x
  obtain ⟨N, hn, no, nx⟩ := mem_nhds_iff.mp hw
  refine ⟨N, no, nx, _, hfin.image f, fun y hy ↦ ?_⟩
  obtain ⟨v, hv, hyv⟩ := mem_sUnion.mp (vc.symm.subset (mem_univ y))
  obtain ⟨z, hz, hzn⟩ := mem_closure_iff.mp hy v (vo v hv) hyv
  exact mem_iUnion₂.mpr ⟨f ⟨v, hv⟩, ⟨⟨v, hv⟩, ⟨z, hz, hn hzn⟩, rfl⟩,
    hf ⟨v, hv⟩ hyv⟩

variable {g : X ≃ₜ X} {ι : Type v} {S : Set (Space g ι)}

/-- The labels for which the entire vertical section survives in a subspace. -/
def full (S : Set (Space g ι)) : Set X := {x | ∀ t, fold g ι (x, t) ∈ S}

/-- A set consists of whole vertical sections. -/
def Saturated (S : Set (Space g ι)) : Prop :=
  ∀ x t, fold g ι (x, t) ∈ S → x ∈ full S

private theorem fibre_closure [Infinite ι] {x : X} (hx : x ∈ full S) (s t : Height ι)
    {N : Set S} (ho : IsOpen N) (ht : (⟨fold g ι (x, t), hx t⟩ : S) ∈ N) :
    (⟨fold g ι (x, s), hx s⟩ : S) ∈ closure N := by
  let f (u : Height ι) : S := ⟨fold g ι (x, u), hx u⟩
  have hc : Continuous f :=
    ((proper_fold g ι).continuous.comp (continuous_const.prodMk continuous_id)).subtype_mk _
  have hd : Dense (f ⁻¹' N) := (ho.preimage hc).dense ⟨t, ht⟩
  exact image_closure_subset_closure_image hc (mem_image_of_mem f (hd s)) |>
    closure_mono (image_preimage_subset _ _)

/-- If the full vertical sections are dense in the base, countable
paracompactness forces every surviving section to be full, provided the base
has countable closed pseudocharacter. -/
theorem saturated_of_countablyParacompact [Infinite ι] [CountablyParacompactSpace S]
    (hc : CountableClosedPseudocharacter X) (hd : Dense (full S)) : Saturated S := by
  intro x t ht s
  by_contra hs
  obtain ⟨W, hw, ho, he⟩ := hc x
  have : Countable W := hw.to_subtype
  let U (i : Option W) : Set X := i.elim univ Subtype.val
  have uo (i) : IsOpen (U i) := by
    cases i with
    | none => exact isOpen_univ
    | some i => exact (ho i.val i.property).1
  have ux (i) : x ∈ U i := by
    cases i with
    | none => trivial
    | some i => exact (ho i.val i.property).2 rfl
  let e (z : X) := fold g ι (z, s)
  let V (i : Option W) := (Subtype.val ⁻¹' (e '' closure (U i)) : Set S)ᶜ
  have vo (i) : IsOpen (V i) :=
    (((section_closed g ι s).isClosedMap _ isClosed_closure).preimage
      continuous_subtypeVal).isOpen_compl
  have vc : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_contra hn
    have hm (i) : y.val ∈ e '' closure (U i) :=
      by_contra fun hy ↦ hn (mem_iUnion.mpr ⟨i, hy⟩)
    obtain ⟨z, -, hz⟩ := hm none
    have hz' : z ∈ ⋂ w ∈ W, closure w := by
      refine mem_iInter₂.mpr fun w h ↦ ?_
      obtain ⟨a, ha, heq⟩ := hm (some ⟨w, h⟩)
      have : a = z := (section_closed g ι s).injective (heq.trans hz.symm)
      subst a
      exact ha
    have : z = x := he.subset hz'
    subst z
    exact hs (show e x ∈ S from hz.symm ▸ y.property)
  obtain ⟨N, no, nt, J, hj, hn⟩ := closure_finitely_covered V vo vc ⟨_, ht⟩
  obtain ⟨O, oo, hO⟩ := isOpen_induced_iff.mp no
  let A := (fun z ↦ fold g ι (z, t)) ⁻¹' O
  have ao : IsOpen A := oo.preimage (section_closed g ι t).continuous
  have ax : x ∈ A := show (⟨_, ht⟩ : S) ∈ Subtype.val ⁻¹' O from hO.symm ▸ nt
  obtain ⟨z, hz, ha, hU⟩ := hd.exists_mem_open (ao.inter (hj.isOpen_biInter fun i _ ↦ uo i))
    ⟨x, ax, mem_iInter₂.mpr fun i _ ↦ ux i⟩
  have ht' : (⟨_, hz t⟩ : S) ∈ N := hO ▸ (show (⟨_, hz t⟩ : S) ∈ Subtype.val ⁻¹' O from ha)
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hn (fibre_closure hz s t no ht'))
  exact hm ⟨z, subset_closure (mem_iInter₂.mp hU i hi), rfl⟩

end TopologyByExample.CofiniteTorus
