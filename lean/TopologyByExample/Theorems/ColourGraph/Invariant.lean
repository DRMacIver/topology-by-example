/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Factor
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Open maps from graphs into second-countable spaces

Every obstruction stated by closed sets in the target and respected
by continuous open maps from the colour space lifts to the graph.
This gives an obstruction to open homeomorphism orbits.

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

/-- Suppose all continuous open maps of the colour space into a given
target send a set of colours into a prescribed closed subset. Every
continuous open map from the graph then satisfies the same constraint. -/
theorem Full.mapsTo {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z] [T0Space Z]
    (h : g.Full) {S : Set Y} {T : Set Z} (ht : IsClosed T)
    (hs : ∀ F : Y → Z, Continuous F → IsOpenMap F → MapsTo F S T)
    {f : X → Z} (hf : Continuous f) (ho : IsOpenMap f) : MapsTo f (g.value ⁻¹' S) T := by
  intro x hx
  by_contra he
  obtain ⟨H,K,hH,-,hm,hk⟩ := g.rectangle (ht.isOpen_compl.preimage hf)
    (show x ∈ f ⁻¹' Tᶜ from he)
  obtain ⟨U,hu,hn,hsub,F,hF,hfac,hopen⟩ := h.factor_inside hf hH ⟨_,hm.1⟩
  obtain ⟨z,hz,heq⟩ := h U hu hn (g.value x)
  have hmem := hk (show z ∈ g.rect H K from ⟨hsub hz,by rw [mem_preimage,heq]; exact hm.2⟩)
  apply hmem
  rw [hfac z hz,heq]
  exact hs F hF (hopen ho) hx

/-- If the graph has open orbits, every closed set of colours preserved
by all continuous open self-maps of the colour space must be open. -/
theorem Full.open_invariant [T0Space Y] [Nonempty D] [OpenOrbitsSpace X]
    (h : g.Full) {S : Set Y} (hc : IsClosed S)
    (hs : ∀ F : Y → Y, Continuous F → IsOpenMap F → MapsTo F S S) : IsOpen S := by
  refine isOpen_iff_forall_mem_open.mpr fun t ht ↦ ?_
  obtain ⟨x,-,rfl⟩ := h univ isOpen_univ univ_nonempty t
  refine ⟨_,?_,h.open_value _ (OpenOrbitsSpace.out x),x,⟨Homeomorph.refl X,rfl⟩,rfl⟩
  rintro _ ⟨_,⟨e,rfl⟩,rfl⟩
  exact h.mapsTo hc hs (g.continuous_value.comp e.continuous)
    (h.open_value.comp e.isOpenMap) (show x ∈ g.value ⁻¹' S from ht)

end GraphMap

end TopologyByExample.ColourGraph
