/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Horizontal
public import TopologyByExample.Theorems.ColourGraph.Factor

/-!
# Recovering the factors of a graph

The zero-dimensional reflection recovers the base. On a smaller
horizontal strip a homeomorphism and its inverse each factor in
the vertical coordinate, giving a homeomorphism of colour spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]


namespace GraphMap

variable {X' D' Y' : Type*} [TopologicalSpace X'] [TopologicalSpace D'] [TopologicalSpace Y']
  {g : GraphMap X D Y} {g' : GraphMap X' D' Y'}
  [BaireSpace D] [PSpace D] [ZeroDimensionalSpace D]
  [BaireSpace D'] [PSpace D'] [ZeroDimensionalSpace D']
  [RegularSpace Y] [SecondCountableTopology Y] [PreconnectedSpace Y]
  [RegularSpace Y'] [SecondCountableTopology Y'] [PreconnectedSpace Y']

/-- A homeomorphism of two graphs defined on their entire bases
induces a homeomorphism of these bases. -/
theorem Full.recover_base (h : g.Full) (h' : g'.Full)
    (hs : Surjective g.base) (hs' : Surjective g'.base) (e : X ≃ₜ X') :
    ∃ F : D ≃ₜ D', ∀ x, F (g.base x) = g'.base (e x) := by
  obtain ⟨F,hF,hf⟩ := h.factor_base hs (g'.continuous_base.comp e.continuous)
  obtain ⟨G,hG,hg⟩ := h'.factor_base hs' (g.continuous_base.comp e.symm.continuous)
  have hl : LeftInverse G F := by
    intro d
    obtain ⟨x,rfl⟩ := hs d
    rw [hf,comp_apply,hg,comp_apply,e.symm_apply_apply]
  have hr : RightInverse G F := by
    intro d
    obtain ⟨x,rfl⟩ := hs' d
    rw [hg,comp_apply,hf,comp_apply,e.apply_symm_apply]
  exact ⟨⟨⟨F,G,hl,hr⟩,hF,hG⟩,hf⟩

/-- Inside every nonempty horizontal open set, a homeomorphism of
graphs acts on the vertical coordinate by a fixed homeomorphism
on some smaller nonempty horizontal open set. -/
theorem Full.recover_colours [T0Space Y] [T0Space Y'] [Nonempty Y]
    (h : g.Full) (h' : g'.Full) (e : X ≃ₜ X') {W : Set D}
    (hw : IsOpen W) (hn : W.Nonempty) :
    ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ W ∧
      ∃ F : Y ≃ₜ Y', ∀ x, g.base x ∈ U → g'.value (e x) = F (g.value x) := by
  obtain ⟨U,hu,hU,hs,F,hF,hf,-⟩ :=
    h.factor_inside (g'.continuous_value.comp e.continuous) hw hn
  obtain ⟨x,hx,-⟩ := h U hu hU (Classical.arbitrary Y)
  obtain ⟨V,hv,hV,ht⟩ := h'.strip (g.continuous_base.comp e.symm.continuous) hu
    (x := e x) (by rwa [comp_apply,e.symm_apply_apply])
  obtain ⟨A,ha,hA,hab,G,hG,hg,-⟩ :=
    h'.factor_inside (g.continuous_value.comp e.symm.continuous) hv hV
  have hl : LeftInverse G F := by
    obtain ⟨z,hz,-⟩ := h' A ha hA (g'.value (e x))
    obtain ⟨B,hb,hB,hb'⟩ := h.strip (g'.continuous_base.comp e.continuous) ha
      (x := e.symm z) (by rwa [comp_apply,e.apply_symm_apply])
    intro y
    obtain ⟨w,hw',rfl⟩ := h B hb hB y
    have hwA : g'.base (e w) ∈ A := hb' w hw'
    have hwU := ht _ (hab hwA)
    rw [comp_apply,e.symm_apply_apply] at hwU
    rw [← hf _ hwU,comp_apply,← hg _ hwA,comp_apply,e.symm_apply_apply]
  have hr : RightInverse G F := by
    intro y
    obtain ⟨w,hw',rfl⟩ := h' A ha hA y
    rw [← hg _ hw',comp_apply,← hf (e.symm w) (ht _ (hab hw')),comp_apply,
      e.apply_symm_apply]
  exact ⟨U,hu,hU,hs,⟨⟨F,G,hl,hr⟩,hF,hG⟩,hf⟩

/-- For nonempty graphs defined on the entire bases, a graph
homeomorphism determines the homeomorphism types of both factors. -/
theorem Full.recover [T0Space Y] [T0Space Y'] [Nonempty X]
    (h : g.Full) (h' : g'.Full) (hs : Surjective g.base) (hs' : Surjective g'.base)
    (e : X ≃ₜ X') : Nonempty (D ≃ₜ D') ∧ Nonempty (Y ≃ₜ Y') := by
  have := Nonempty.map g.value ‹Nonempty X›
  have := Nonempty.map g.base ‹Nonempty X›
  obtain ⟨F,-⟩ := h.recover_base h' hs hs' e
  obtain ⟨_,-,-,-,G,-⟩ := h.recover_colours h' e isOpen_univ univ_nonempty
  exact ⟨⟨F⟩,⟨G⟩⟩

end GraphMap

end TopologyByExample.ColourGraph
