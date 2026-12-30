/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Uniform
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Topology.Metrizable.Urysohn

/-!
# The vertical cover on a uniform strip

Refining a cover on a strip reduces to refining an open cover of an
open subspace of the vertical factor.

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

variable {ι : Type*} {U : ι → Set X} {H : Set D}

/-- The largest open vertical set whose rectangle over this strip lies
in the indicated cover member. -/
def allowed (U : ι → Set X) (H : Set D) (i : ι) : Set Y :=
  ⋃₀ {V | IsOpen V ∧ g.rect H V ⊆ U i}

/-- The open part of the vertical factor covered on the whole strip. -/
def colours (U : ι → Set X) (H : Set D) : Set Y := ⋃ i, g.allowed U H i

/-- The vertical cover is open. -/
theorem open_allowed (U : ι → Set X) (H : Set D) (i : ι) : IsOpen (g.allowed U H i) :=
  isOpen_sUnion fun _ h ↦ h.1

/-- The region covered by the vertical cover is open. -/
theorem open_colours (U : ι → Set X) (H : Set D) : IsOpen (g.colours U H) :=
  isOpen_iUnion (g.open_allowed U H)

/-- The rectangular trace refines the indicated cover member. -/
theorem rect_allowed (U : ι → Set X) (H : Set D) (i : ι) :
    g.rect H (g.allowed U H i) ⊆ U i := by
  intro x hx
  obtain ⟨V,⟨-,hs⟩,hv⟩ := mem_sUnion.mp hx.2
  exact hs ⟨hx.1,hv⟩

variable {g}

/-- Every vertical value occurring on a uniform strip is covered. -/
theorem Uniform.mem_colours (h : g.Uniform U H) {x : X} (hx : g.base x ∈ H) :
    g.value x ∈ g.colours U H := by
  obtain ⟨i,V,ho,hm,hs⟩ := h x hx
  exact mem_iUnion.mpr ⟨i,mem_sUnion.mpr ⟨V,⟨ho,hs⟩,hm⟩⟩

/-- The vertical cover pulled back to the subspace of allowed colours. -/
def vertical (g : GraphMap X D Y) (U : ι → Set X) (H : Set D) (i : ι) :
    Set (g.colours U H) := Subtype.val ⁻¹' g.allowed U H i

/-- The vertical subspace cover is open. -/
theorem open_vertical (g : GraphMap X D Y) (U : ι → Set X) (H : Set D) (i : ι) :
    IsOpen (g.vertical U H i) := (g.open_allowed U H i).preimage continuous_subtypeVal

/-- The vertical subspace cover covers all allowed colours. -/
theorem vertical_cover (g : GraphMap X D Y) (U : ι → Set X) (H : Set D) :
    ⋃ i, g.vertical U H i = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨i,hi⟩ := mem_iUnion.mp y.property
  exact mem_iUnion.mpr ⟨i,hi⟩

/-- Restrict attention to local finiteness on the indicated part of a cover. -/
def FiniteAt (V : ι → Set X) (x : X) : Prop :=
  ∃ t ∈ 𝓝 x, {i | (V i ∩ t).Nonempty}.Finite

/-- A uniform open strip has a precise open refinement locally finite at
each point over that strip. -/
theorem Uniform.finite_refinement [RegularSpace Y] [SecondCountableTopology Y]
    (h : g.Uniform U H) (ho : IsOpen H) :
    ∃ V : ι → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i ∩ g.base ⁻¹' H) ∧
      (∀ x, g.base x ∈ H → x ∈ ⋃ i, V i) ∧ ∀ x, g.base x ∈ H → FiniteAt V x := by
  have : ParacompactSpace (g.colours U H) := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨W,hw,hcov,hf,hs⟩ := precise_refinement (g.vertical U H)
    (g.open_vertical U H) (g.vertical_cover U H)
  let V (i : ι) := g.rect H (Subtype.val '' W i)
  refine ⟨V,fun i ↦ g.rect_open ho ((g.open_colours U H).isOpenMap_subtypeVal _ (hw i)),
    fun i x hx ↦ ⟨?_,hx.1⟩,fun x hx ↦ ?_,fun x hx ↦ ?_⟩
  · obtain ⟨t,ht,he⟩ := hx.2
    exact g.rect_allowed U H i ⟨hx.1,show g.value x ∈ g.allowed U H i from
      he ▸ (show t.val ∈ g.allowed U H i from hs i ht)⟩
  · let t : g.colours U H := ⟨_,h.mem_colours hx⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hcov.symm.subset (mem_univ t))
    exact mem_iUnion.mpr ⟨i,hx,t,hi,rfl⟩
  obtain ⟨T,ht,hfin⟩ := hf ⟨_,h.mem_colours hx⟩
  obtain ⟨O,hsub,hopen,hm⟩ := mem_nhds_iff.mp ht
  have hO := (g.open_colours U H).isOpenMap_subtypeVal _ hopen
  refine ⟨_,(hO.preimage g.continuous_value).mem_nhds (mem_image_of_mem _ hm),hfin.subset ?_⟩
  rintro i ⟨z,hz,hz'⟩
  obtain ⟨a,ha,he⟩ := hz.2
  obtain ⟨b,hb,he'⟩ := hz'
  have hab : b = a := Subtype.ext (he'.trans he.symm)
  exact ⟨a,ha,hsub (hab ▸ hb)⟩

end GraphMap

end TopologyByExample.ColourGraph
