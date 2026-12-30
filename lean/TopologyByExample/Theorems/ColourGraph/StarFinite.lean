/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.ColourGraph.Clopen
import all TopologyByExample.Theorems.StarCountableCovers
import Mathlib.Logic.Relation

/-!
# Star-finite refinements and continuous injections into P-spaces

These injections supply clopen neighbourhoods in a strongly
paracompact space even though they need not be embeddings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace Relation StarCountableCover

variable {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]

/-- Around every point of a strongly paracompact space, countably many
terms of any given open cover already cover a clopen neighbourhood. -/
theorem countable_clopen [h : StronglyParacompactSpace X] {ι : Type*}
    (V : ι → Set X) (ho : ∀ i, IsOpen (V i)) (hc : ⋃ i, V i = univ) (x : X) :
    ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ ∃ S : Set ι, S.Countable ∧ C ⊆ ⋃ i ∈ S, V i := by
  obtain ⟨R,hr,hs⟩ := h.refineCover (range V) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  let U := fun j : R 0 ↦ j.val
  have hstar : StarCountableCover U := by
    refine ⟨fun j ↦ (hr 0).isOpen _ j.property,sUnion_eq_iUnion.symm.trans (hr 0).cover,?_⟩
    intro j
    refine ((hs _ j.property).countable.preimage Subtype.val_injective).mono ?_
    exact fun k hk ↦ ⟨k.property,hk⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hstar.cover.symm.subset (mem_univ x))
  let C := ⋃ j ∈ component U i, U j
  have hclosed : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro y hy
    obtain ⟨j,hj⟩ := mem_iUnion.mp (hstar.cover.symm.subset (mem_univ y))
    refine ⟨U j,fun z hz hzc ↦ hy ?_,hstar.isOpen j,hj⟩
    obtain ⟨k,hk,hzk⟩ := mem_iUnion₂.mp hzc
    exact mem_iUnion₂.mpr ⟨j,ReflTransGen.tail hk ⟨z,hz,hzk⟩,hj⟩
  have refines (j : R 0) : ∃ k, U j ⊆ V k := by
    obtain ⟨_,⟨k,rfl⟩,he⟩ := (hr 0).refines _ j.property
    exact ⟨k,he⟩
  choose k hk using refines
  refine ⟨C,⟨hclosed,isOpen_biUnion fun j _ ↦ hstar.isOpen j⟩,
    mem_iUnion₂.mpr ⟨i,ReflTransGen.refl,hi⟩,_,(hstar.component_countable i).image k,?_⟩
  intro z hz
  obtain ⟨j,hj,hm⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨k j,mem_image_of_mem k hj,hk j hm⟩

/-- A strongly paracompact space admitting a continuous injection into
a zero-dimensional T₁ P-space must be zero-dimensional. -/
theorem zero_dimensional_of_injection [StronglyParacompactSpace X]
    [ZeroDimensionalSpace D] [T1Space D] [PSpace D] {f : X → D}
    (hf : Continuous f) (hi : Injective f) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    fun x U hx hu ↦ ?_
  have aux (y : X) : ∃ (V : Set X) (H : Set D), IsOpen V ∧ y ∈ V ∧
      IsClopen H ∧ f x ∈ H ∧ V ∩ f ⁻¹' H ⊆ U := by
    by_cases he : x = y
    · exact ⟨U,univ,hu,he ▸ hx,isClopen_univ,mem_univ _,inter_subset_left⟩
    have hm : f x ∈ ({f y}ᶜ : Set D) := hi.ne he
    obtain ⟨H,hh,hx',hs⟩ := exists_isClopen_mem_of_isOpen isClosed_singleton.isOpen_compl hm
    exact ⟨_,H,(hh.preimage hf).isClosed.isOpen_compl,fun h ↦ hs h rfl,hh,hx',
      fun _ h ↦ (h.1 h.2).elim⟩
  choose V H hv hm hh hx' hs using aux
  obtain ⟨C,hc,hm',S,ht,hsub⟩ := countable_clopen V hv
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y,hm y⟩) x
  have : Countable S := ht.to_subtype
  let K := ⋂ y : S, H y.val
  have hk : IsClopen K := ⟨isClosed_iInter fun y ↦ (hh y.val).isClosed,
    PSpace.isOpen_iInter _ fun y ↦ (hh y.val).isOpen⟩
  refine ⟨_,hc.inter (hk.preimage hf),⟨hm',mem_iInter.mpr fun y ↦ hx' y.val⟩,?_⟩
  intro z hz
  obtain ⟨y,hy,hz'⟩ := mem_iUnion₂.mp (hsub hz.1)
  exact hs y ⟨hz',mem_iInter.mp (show f z ∈ K from hz.2) ⟨y,hy⟩⟩

end TopologyByExample.ColourGraph
