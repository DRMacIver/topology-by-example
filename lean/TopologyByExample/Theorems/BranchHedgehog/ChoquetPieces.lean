/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.ChoquetGlue
import Mathlib.Tactic.TypeStar

/-!
# Strong Choquet games on fibres and on a space split into two parts

A continuous map to a scattered space allows the marked game
to be played on its fibres. Open sets and their complements
also support a gluing argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Choquet

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space with strongly Choquet fibres over a scattered space is strongly Choquet. -/
theorem fibres [ScatteredSpace Y] {f : X → Y} (hf : Continuous f)
    (hs : ∀ y ∈ range f, StronglyChoquetSpace (f ⁻¹' {y})) :
    StronglyChoquetSpace X := by
  apply glue
  intro A _ ha
  obtain ⟨y, ⟨x, hx, rfl⟩, V, hv, ht⟩ :=
    scatteredSpace_iff_exists_isolated.mp (inferInstance : ScatteredSpace Y) _ (ha.image f)
  exact ⟨_, isOpen_interior.preimage hf, ⟨x, mem_interior_iff_mem_nhds.mpr hv, hx⟩,
    _, hs _ (mem_range_self x), fun a h ↦ ht ⟨interior_subset h.1, a, h.2, rfl⟩⟩

/-- A space is strongly Choquet if an open set and its complement are. -/
theorem open_part {U : Set X} (hu : IsOpen U)
    (ho : StronglyChoquetSpace U) (hc : StronglyChoquetSpace (Uᶜ : Set X)) :
    StronglyChoquetSpace X := by
  apply glue
  intro A _ ha
  by_cases h : (U ∩ A).Nonempty
  · exact ⟨U, hu, h, U, ho, inter_subset_left⟩
  exact ⟨univ, isOpen_univ, ha.mono (fun _ hm ↦ ⟨trivial, hm⟩), _, hc,
    fun x hx hu' ↦ h ⟨x, hu', hx.2⟩⟩

end Choquet

end TopologyByExample.BranchHedgehog
