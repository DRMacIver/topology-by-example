/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCategory
public import TopologyByExample.Theorems.ColourGraph.BaireGraph
public import TopologyByExample.Theorems.CompletelyBaire
public import TopologyByExample.Theorems.DenseSets

/-!
# Closed subspaces of graphs of everywhere dense colourings

Over sufficiently small horizontal open strips a closed subspace
restricts the vertical coordinate to a fixed closed set. Away from
these strips only isolated points can occur in relative open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

variable {g} {F : Set X} {H : Set D} {T : Set Y}

private theorem baire_strip [BaireSpace D] [PSpace D] [SecondCountableTopology Y]
    (h : g.Full) (hy : CompletelyBaire Y) (hh : IsOpen H) (ht : IsClosed T)
    (he : ∀ x : X, g.base x ∈ H → (x ∈ F ↔ g.value x ∈ T)) :
    BaireSpace {z : F | g.base z.val ∈ H} := by
  let S := {z : F | g.base z.val ∈ H}
  let p : S → H := fun z ↦ ⟨_,z.property⟩
  let q : S → T := fun z ↦ ⟨_,(he _ z.property).mp z.val.property⟩
  have hp : Continuous p :=
    (g.continuous_base.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  have hq : Continuous q :=
    (g.continuous_value.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
  let r : GraphMap S H T :=
    { base := p
      value := q
      injective := fun _ _ h' ↦ Subtype.ext (Subtype.ext (g.injective
        (congrArg Subtype.val h')))
      inducing := IsInducing.of_comp (g := Prod.map (Subtype.val : H → D) (Subtype.val : T → Y))
        (hp.prodMk hq) (continuous_subtypeVal.prodMap continuous_subtypeVal)
        (g.inducing.comp (IsInducing.subtypeVal.comp IsInducing.subtypeVal)) }
  have hf : r.Full := by
    intro U ho hn t
    obtain ⟨x,⟨d,hd,hde⟩,hx⟩ := h _ (hh.isOpenMap_subtypeVal U ho)
      (hn.image Subtype.val) t.val
    have hx' : g.base x ∈ H := hde ▸ d.property
    have hxf : x ∈ F := (he x hx').mpr (hx.symm ▸ t.property)
    let z : S := ⟨⟨x,hxf⟩,hx'⟩
    exact ⟨z,(show d = r.base z from Subtype.ext hde) ▸ hd,Subtype.ext hx⟩
  have := hy T ht
  have := hh.isOpenEmbedding_subtypeVal.baireSpace
  exact hf.baire

/-- Graphs over nodec P-spaces with each colour dense are completely
Baire if the vertical factor is completely Baire, regular and second countable. -/
theorem Full.completely_baire [PSpace D] [RegularSpace Y]
    [SecondCountableTopology Y] (h : g.Full) (hd : NodecSpace D) (hy : CompletelyBaire Y) :
    CompletelyBaire X := by
  have : BaireSpace D := NodecSpace.baire_of_almostP hd AlmostPSpace.of_pSpace
  intro F hF
  let p := fun z : F ↦ g.base z.val
  have hp : Continuous p := g.continuous_base.comp continuous_subtypeVal
  obtain ⟨s⟩ := g.side_exists (A := Fᶜ) (B := (Fᶜ)ᶜ)
    (by rw [compl_compl,hF.closure_eq]; exact disjoint_compl_left)
  have hn := (isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨stable.isOpen s.horizontal,stable.dense s.horizontal⟩).2
  refine ⟨fun V ho hv ↦ dense_iff_inter_open.mpr fun W hw hw' ↦ ?_⟩
  by_cases hs : ∃ x ∈ W, p x ∈ stable s.H
  · obtain ⟨x,hx,hm⟩ := hs
    obtain ⟨H,T,hh,hx',ht,he⟩ := s.vertical_local hm
    let S := p ⁻¹' H
    have hS : IsOpen S := hh.preimage hp
    have : BaireSpace S := baire_strip (F := F) h hy hh ht.isClosed_compl
      fun z hz ↦ by simpa only [mem_compl_iff,not_not] using not_congr (he z hz)
    have hden := dense_iInter_of_isOpen
      (fun n ↦ (ho n).preimage (continuous_subtypeVal (p := (· ∈ S))))
      (fun n ↦ (hv n).preimage hS.isOpenMap_subtypeVal)
    obtain ⟨z,hz,hz'⟩ := hden.exists_mem_open (hw.preimage continuous_subtypeVal)
      ⟨⟨x,hx'⟩,hx⟩
    exact ⟨z.val,hz',mem_iInter.mpr fun n ↦ mem_iInter.mp hz n⟩
  obtain ⟨x,hx⟩ := hw'
  have hdis := NodecSpace.iff_discrete.mp hd _ hn
  obtain ⟨H,hh,he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdis
    (p x) (fun hx' ↦ hs ⟨x,hx,hx'⟩)
  have hm : p x ∈ H := (he.symm.subset (mem_singleton _)).1
  refine ⟨x,hx,mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨y,hy',hy''⟩ := (hv n).exists_mem_open (hw.inter (hh.preimage hp)) ⟨x,hx,hm⟩
  have hyx : p y = p x := he.subset ⟨hy''.2,fun hz ↦ hs ⟨y,hy''.1,hz⟩⟩
  exact (show y = x from Subtype.ext (g.injective hyx)) ▸ hy'

end GraphMap

end TopologyByExample.ColourGraph
