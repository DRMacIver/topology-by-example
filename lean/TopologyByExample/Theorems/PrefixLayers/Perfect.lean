/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Tails
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Topology.Separation.GDelta

/-!
# Closed sets in countably many layers with discrete tips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

namespace Diagram

open Space

variable (d : Diagram I K)

/-- A countable list of open sets suffices to get the right trace on
one layer. Away from it there is no condition. -/
theorem layer_gdelta [PerfectlyNormalSpace K] {F : Set d.Space} (hf : IsClosed F)
    (s : List Bool) : IsGδ (d.fibre s '' (d.fibre s ⁻¹' F)ᶜ)ᶜ := by
  obtain ⟨G, ho, he⟩ :=
    (PerfectlyNormalSpace.closed_gdelta (d.trace_closed hf s)).eq_iInter_nat
  rw [he, compl_iInter, image_iUnion, compl_iUnion]
  exact .iInter_of_isOpen fun n ↦ (d.closed_image _ (ho n).isClosed_compl).isOpen_compl

theorem closed_gdelta [PerfectlyNormalSpace K] {F : Set d.Space} (hf : IsClosed F) :
    IsGδ F := by
  let T : Set I := {i | tip i ∉ F}
  have he : F = ((tip : I → d.Space) '' T)ᶜ ∩
      ⋂ s, (d.fibre s '' (d.fibre s ⁻¹' F)ᶜ)ᶜ := by
    ext z
    constructor
    · intro hz
      refine ⟨?_, mem_iInter.mpr fun s ↦ ?_⟩
      · rintro ⟨i, hi, rfl⟩
        exact hi hz
      rintro ⟨x, hx, rfl⟩
      exact hx hz
    rintro ⟨ht, h⟩
    cases z with
    | tip i => exact by_contra fun hi ↦ ht ⟨i, hi, rfl⟩
    | layer s x => exact by_contra fun hx ↦ mem_iInter.mp h s ⟨x, hx, rfl⟩
  rw [he]
  exact (d.closed_tips T).isOpen_compl.isGδ.inter (.iInter (d.layer_gdelta hf))

theorem perfect [PerfectlyNormalSpace K] (h : UltranormalSpace d.Space) :
    PerfectlyNormalSpace d.Space :=
  by
    have : NormalSpace d.Space := normal_of_ultranormal
    exact ⟨fun _ hf ↦ d.closed_gdelta hf⟩

end Diagram

end

end TopologyByExample.PrefixLayers
