/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Rectangles
public import TopologyByExample.Theorems.ColourGraph.DiscreteLabels

/-!
# A locally finite family covering the exceptional points of a graph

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

/-- Over a nowhere dense set, use disjoint clopen horizontal
neighbourhoods of the individual projections. Their local finiteness
in the whole base makes the traced family locally finite everywhere. -/
theorem exceptional_refinement [T1Space D] [PSpace D]
    (h : ClopenOnNowhereDense D) (c : D ↪ (ℕ → Bool)) {E : Set D} (he : IsNowhereDense E)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ W : (g.base ⁻¹' E) → Set X, (∀ j, IsOpen (W j)) ∧ LocallyFinite W ∧
      (g.base ⁻¹' E ⊆ ⋃ j, W j) ∧ ∀ j, ∃ i, W j ⊆ U i := by
  let S := g.base ⁻¹' E
  let e : S ↪ D := ⟨fun x ↦ g.base x,g.injective.comp Subtype.val_injective⟩
  have hr : IsNowhereDense (range e) :=
    he.mono (by rintro _ ⟨x,rfl⟩; exact x.property)
  choose i hi using fun x : S ↦ mem_iUnion.mp (hc.symm.subset (mem_univ x.val))
  choose H K hh hk hm hs using fun x : S ↦ g.rectangle (ho (i x)) (hi x)
  obtain ⟨C,hop,hmem,hsub,-,hl⟩ :=
    h.discrete_labels e hr (e.trans c) H hh fun x ↦ (hm x).1
  let W (j : S) := g.rect (C j) (K j)
  refine ⟨W,fun j ↦ g.rect_open (hop j).isOpen (hk j),fun x ↦ ?_,
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x,hx⟩,hmem _,(hm _).2⟩,
    fun j ↦ ⟨i j, fun _ h' ↦ hs j ⟨hsub j h'.1,h'.2⟩⟩⟩
  obtain ⟨T,ht,hfin⟩ := hl (g.base x)
  refine ⟨_,g.continuous_base.continuousAt.preimage_mem_nhds ht,hfin.subset ?_⟩
  rintro j ⟨y,hy,hy'⟩
  exact ⟨g.base y,hy.1,hy'⟩

end GraphMap

end TopologyByExample.ColourGraph
