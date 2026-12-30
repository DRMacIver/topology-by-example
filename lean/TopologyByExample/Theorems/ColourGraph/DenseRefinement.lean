/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.VerticalCover

/-!
# Gluing locally finite refinements over disjoint open strips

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

variable {ι : Type*} {U : ι → Set X}

/-- With a possible exception over one nowhere dense closed set, there
is a locally finite open refinement of the whole cover. -/
theorem dense_refinement [BaireSpace D] [PSpace D] [RegularSpace Y] [SecondCountableTopology Y]
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ (E : Set D) (V : ι → Set X), IsClosed E ∧ IsNowhereDense E ∧
      (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧
      (∀ x, g.base x ∉ E → x ∈ ⋃ i, V i) ∧ ∀ x, g.base x ∉ E → FiniteAt V x := by
  obtain ⟨M,hm,hd,hden⟩ := g.uniform_strips ho hc
  choose F hf hs hcov hl using fun H : M ↦
    (hm _ H.property).2.finite_refinement (hm _ H.property).1
  have he := isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨isOpen_sUnion fun _ h ↦ (hm _ h).1,hden⟩
  let V (i : ι) := ⋃ H : M, F H i
  refine ⟨_,V,he.1,he.2,fun i ↦ isOpen_iUnion fun H ↦ hf H i,fun i ↦ ?_,
    fun x hx ↦ ?_,fun x hx ↦ ?_⟩
  · exact iUnion_subset fun H ↦ (hs H i).trans inter_subset_left
  · obtain ⟨H,hH,hh⟩ := mem_sUnion.mp (not_not.mp hx)
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov ⟨H,hH⟩ x hh)
    exact mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨⟨H,hH⟩,hi⟩⟩
  obtain ⟨H,hH,hh⟩ := mem_sUnion.mp (not_not.mp hx)
  obtain ⟨T,ht,ht'⟩ := hl ⟨H,hH⟩ x hh
  have hx' := ((hm H hH).1.preimage g.continuous_base).mem_nhds
    (show x ∈ g.base ⁻¹' H from hh)
  refine ⟨_,inter_mem ht hx',ht'.subset ?_⟩
  rintro i ⟨y,hy,hy',hy''⟩
  obtain ⟨⟨K,hK⟩,hk⟩ := mem_iUnion.mp hy
  rcases eq_or_ne K H with rfl | hne
  · exact ⟨y,hk,hy'⟩
  exact (disjoint_left.mp (hd hK hH hne) (hs ⟨K,hK⟩ i hk).2 hy'').elim

end GraphMap

end TopologyByExample.ColourGraph
