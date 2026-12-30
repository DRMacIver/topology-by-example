/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.VerticalCover
public import TopologyByExample.Theorems.ColourGraph.DisjointCover
import TopologyByExample.Theorems.Connectedness

/-!
# Disjoint refinements when the vertical space is zero-dimensional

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

variable [ZeroDimensionalSpace Y] [SecondCountableTopology Y] {ι : Type*} {U : ι → Set X}

variable {g} in
/-- A uniform strip can be partitioned by pulling back a disjoint
vertical refinement. -/
theorem Uniform.partition {H : Set D} (h : g.Uniform U H) (ho : IsOpen H) :
    PartitionOn U (g.base ⁻¹' H) := by
  have : ZeroDimensionalSpace (g.colours U H) :=
    zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have : UltraparacompactSpace (g.colours U H) := ultra_of_zero_lindelof
  obtain ⟨W,hw,hs,hd,hcov⟩ := PartitionOn.of_ultra
    (g.open_vertical U H) (g.vertical_cover U H)
  let V (i : ι) := g.rect H (Subtype.val '' W i)
  refine ⟨V,fun i ↦ g.rect_open ho ((g.open_colours U H).isOpenMap_subtypeVal _ (hw i)),
    fun i x hx ↦ ⟨?_,hx.1⟩,fun i j hne ↦ disjoint_left.mpr fun x hx hy ↦ ?_,fun x hx ↦ ?_⟩
  · obtain ⟨t,ht,he⟩ := hx.2
    exact g.rect_allowed U H i ⟨hx.1,show g.value x ∈ g.allowed U H i from
      he ▸ (show t.val ∈ g.allowed U H i from (hs i ht).1)⟩
  · obtain ⟨a,ha,he⟩ := hx.2
    obtain ⟨b,hb,he'⟩ := hy.2
    have hab : b = a := Subtype.ext (he'.trans he.symm)
    exact disjoint_left.mp (hd hne) ha (hab ▸ hb)
  let t : g.colours U H := ⟨_,h.mem_colours hx⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov (mem_univ t))
  exact mem_iUnion.mpr ⟨i,hx,t,hi,rfl⟩

/-- Outside a closed nowhere dense exceptional set on the base, there
is a disjoint precise open refinement. -/
theorem partition_off_thin [BaireSpace D] [PSpace D]
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ E : Set D, IsNowhereDense E ∧ PartitionOn U (g.base ⁻¹' E)ᶜ := by
  obtain ⟨M,hm,hd,hden⟩ := g.uniform_strips ho hc
  have he := isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨isOpen_sUnion fun _ h ↦ (hm _ h).1,hden⟩
  refine ⟨_,he.2,?_⟩
  rw [preimage_compl,compl_compl,sUnion_eq_iUnion,preimage_iUnion]
  exact PartitionOn.iUnion
    (fun i j hne ↦ (hd i.property j.property (fun h ↦ hne (Subtype.ext h))).preimage _)
    fun i ↦ (hm _ i.property).2.partition (hm _ i.property).1

end GraphMap

end TopologyByExample.ColourGraph
