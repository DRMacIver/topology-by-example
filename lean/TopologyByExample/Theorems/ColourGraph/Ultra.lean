/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecCategory
public import TopologyByExample.Theorems.ColourGraph.StripPartitions
public import TopologyByExample.Theorems.ColourGraph.DiscreteLabels

/-!
# Ultraparacompact graphs with zero-dimensional vertical factor

Use clopen rectangles to capture the exceptional points in a clopen
region. A disjoint strip refinement works on its complement.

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

variable [ZeroDimensionalSpace Y] [T1Space D] [PSpace D]
  {ι : Type*} {U : ι → Set X}

/-- Cover the points above a nowhere dense horizontal set by disjoint
clopen rectangles of clopen union. -/
theorem partition_near_thin
    (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool)) {E : Set D} (he : IsNowhereDense E)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ P : Set X, IsClopen P ∧ g.base ⁻¹' E ⊆ P ∧ PartitionOn U P := by
  let S := g.base ⁻¹' E
  let e : S ↪ D := ⟨fun x ↦ g.base x,g.injective.comp Subtype.val_injective⟩
  have hr : IsNowhereDense (range e) :=
    he.mono (by rintro _ ⟨x,rfl⟩; exact x.property)
  choose i hi using fun x : S ↦ mem_iUnion.mp (hc.symm.subset (mem_univ x.val))
  choose H K hh hk hm hs using fun x : S ↦ g.rectangle (ho (i x)) (hi x)
  obtain ⟨C,hop,hmem,hsub,hd,hl⟩ :=
    h.discrete_labels e hr (e.trans c) H hh fun x ↦ (hm x).1
  choose T ht hx ht' using fun x : S ↦ exists_isClopen_mem_of_isOpen (hk x)
    (show g.value x ∈ K x from (hm x).2)
  let W (j : S) := g.rect (C j) (T j)
  have hw (j : S) : IsClopen (W j) :=
    (IsClopen.preimage (hop j) g.continuous_base).inter ((ht j).preimage g.continuous_value)
  have hfin : LocallyFinite W := by
    intro x
    obtain ⟨V,hv,hf⟩ := hl (g.base x)
    refine ⟨_,g.continuous_base.continuousAt.preimage_mem_nhds hv,hf.subset ?_⟩
    rintro j ⟨y,hy,hy'⟩
    exact ⟨g.base y,hy.1,hy'⟩
  refine ⟨⋃ j, W j,⟨hfin.isClosed_iUnion fun j ↦ (hw j).isClosed,
    isOpen_iUnion fun j ↦ (hw j).isOpen⟩,fun x hm' ↦ ?_,
    PartitionOn.of_disjoint (fun j ↦ (hw j).isOpen) ?_ ?_⟩
  · exact mem_iUnion.mpr ⟨⟨x,hm'⟩,hmem _,hx _⟩
  · exact fun _ _ hne ↦ disjoint_left.mpr fun _ ha hb ↦ disjoint_left.mp (hd hne) ha.1 hb.1
  exact fun j ↦ ⟨i j,fun _ h' ↦ hs j ⟨hsub j h'.1,ht' j h'.2⟩⟩

variable [SecondCountableTopology Y]

include g in
/-- Disjoint clopen patches at exceptional points combine with the
partition of the dense union of strips. -/
theorem partition (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool))
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) : PartitionOn U univ := by
  have : BaireSpace D :=
    NodecSpace.baire_of_almostP (fun _ he ↦ h.closed he) AlmostPSpace.of_pSpace
  obtain ⟨E,he,hr⟩ := g.partition_off_thin ho hc
  obtain ⟨P,hp,hs,ht⟩ := g.partition_near_thin h c he ho hc
  have h' := hr.inter hp.compl.isOpen
  rw [inter_eq_right.mpr (compl_subset_compl.mpr hs)] at h'
  rw [← union_compl_self P]
  exact ht.union h' disjoint_compl_right

include g in
/-- Over a base of size at most continuum with clopen cuts, every graph
into a second-countable zero-dimensional space is ultraparacompact. -/
theorem ultraparacompact (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool)) :
    UltraparacompactSpace X := by
  refine ⟨fun R ho hc ↦ ?_⟩
  let V := fun j : R ↦ j.val
  obtain ⟨W,hw,hs,hd,ht⟩ := g.partition h c (U := V) (fun j ↦ ho _ j.property)
    (sUnion_eq_iUnion.symm.trans hc)
  refine ⟨fun _ ↦ range W,fun _ ↦
    ⟨forall_mem_range.mpr hw,by rw [sUnion_range]; exact univ_subset_iff.mp ht,?_⟩,?_⟩
  · rintro _ ⟨j,rfl⟩
    exact ⟨_,j.property,(hs j).trans inter_subset_left⟩
  rintro x _ ⟨⟨i,rfl⟩,hi⟩ _ ⟨⟨j,rfl⟩,hj⟩
  exact congrArg W (Classical.byContradiction fun hne ↦ disjoint_left.mp (hd hne) hi hj)

end GraphMap

end TopologyByExample.ColourGraph
