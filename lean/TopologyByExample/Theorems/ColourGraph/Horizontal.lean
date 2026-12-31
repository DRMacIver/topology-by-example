/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Fibres

/-!
# The zero-dimensional reflection of a graph

When the colour space is connected, every clopen set of the graph
is locally described by horizontal coordinates alone. If the base
projection is onto, the clopen algebra is precisely that of the base.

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


variable {g} [BaireSpace D] [PSpace D] [RegularSpace Y] [SecondCountableTopology Y]
  [PreconnectedSpace Y]

/-- Every point of a graph clopen has a horizontal neighbourhood
contained in that clopen. -/
theorem Full.horizontal (h : g.Full) (ha : IsClopen A) {x : X} (hx : x ∈ A) :
    ∃ H, IsOpen H ∧ g.base x ∈ H ∧ g.base ⁻¹' H ⊆ A := by
  obtain ⟨H,K,ho,-,hm,hs⟩ := g.rectangle ha.isOpen hx
  refine ⟨H,ho,hm.1,fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨J,L,hj,-,hm',hs'⟩ := g.rectangle ha.compl.isOpen (show y ∈ Aᶜ from hn)
  obtain ⟨U,V,hu,hU,hsub,hv,he⟩ := h.local_clopen ha (ho.inter hj) ⟨_,hy,hm'.1⟩
  obtain ⟨u,hu',heq⟩ := h U hu hU (g.value x)
  have hmem : g.value u ∈ V :=
    (he u hu').mp (hs ⟨(hsub hu').1,by rw [mem_preimage,heq]; exact hm.2⟩)
  obtain ⟨v,hv',heq'⟩ := h U hu hU (g.value y)
  have hc := hs' (show v ∈ g.rect J L from
    ⟨(hsub hv').2,by rw [mem_preimage,heq']; exact hm'.2⟩)
  exact hc ((he v hv').mpr ((hv.eq_univ ⟨_,hmem⟩).symm.subset (mem_univ _)))

/-- For a graph over the entire base, its clopen subsets are exactly
the inverse images of clopen subsets of the base. -/
theorem Full.clopen_iff (h : g.Full) (hs : Surjective g.base) :
    IsClopen A ↔ ∃ H, IsClopen H ∧ g.base ⁻¹' H = A := by
  have ho (B : Set X) (hb : IsClopen B) : IsOpen (g.base '' B) := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨H,hH,hm,hsub⟩ := h.horizontal hb hx
    refine ⟨H,fun d hd ↦ ?_,hH,hm⟩
    obtain ⟨y,rfl⟩ := hs d
    exact ⟨y,hsub hd,rfl⟩
  constructor
  · intro ha
    refine ⟨_,⟨isOpen_compl_iff.mp ?_,ho A ha⟩,preimage_image_eq _ g.injective⟩
    rw [← image_compl_eq (f := g.base) ⟨g.injective,hs⟩]
    exact ho _ ha.compl
  rintro ⟨H,hH,rfl⟩
  exact hH.preimage g.continuous_base

/-- A continuous map to a zero-dimensional space factors through the
horizontal projection if this projection is onto. -/
theorem Full.factor_base {Z : Type*} [TopologicalSpace Z] [ZeroDimensionalSpace Z]
    (h : g.Full) (hs : Surjective g.base) {f : X → Z} (hf : Continuous f) :
    ∃ F : D → Z, Continuous F ∧ ∀ x, F (g.base x) = f x := by
  let e := Equiv.ofBijective g.base ⟨g.injective,hs⟩
  refine ⟨f ∘ e.symm,isTopologicalBasis_isClopen.continuous_iff.mpr ?_,fun x ↦ ?_⟩
  · intro U hu
    obtain ⟨H,hH,he⟩ := (h.clopen_iff hs).mp ((show IsClopen U from hu).preimage hf)
    have he' : (f ∘ e.symm) ⁻¹' U = H := by
      ext d
      obtain ⟨x,rfl⟩ := e.surjective d
      rw [mem_preimage,comp_apply,e.symm_apply_apply]
      exact (Set.ext_iff.mp he x).symm
    rw [he']
    exact hH.isOpen
  exact congrArg f (e.symm_apply_apply x)

/-- A continuous map to a zero-dimensional space takes a whole horizontal
neighbourhood into any prescribed neighbourhood of the image point. -/
theorem Full.strip {Z : Type*} [TopologicalSpace Z] [ZeroDimensionalSpace Z]
    (h : g.Full) {f : X → Z} (hf : Continuous f)
    {W : Set Z} (ho : IsOpen W) {x : X} (hx : f x ∈ W) :
    ∃ U, IsOpen U ∧ U.Nonempty ∧ ∀ z, g.base z ∈ U → f z ∈ W := by
  obtain ⟨C,hc,hm,hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hx ho
  obtain ⟨U,hu,hm',hs'⟩ := h.horizontal ((show IsClopen C from hc).preimage hf)
    (show x ∈ f ⁻¹' C from hm)
  exact ⟨U,hu,⟨_,hm'⟩,fun _ h ↦ hs (hs' h)⟩

end GraphMap

end TopologyByExample.ColourGraph
