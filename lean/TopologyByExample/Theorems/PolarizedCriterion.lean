/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolarizedMarkers
public import TopologyByExample.Theorems.PolarizedSufficient
public import TopologyByExample.Theorems.OmegaSelectionPowers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# A criterion for polarized ω-cover partitions

On T₁ spaces with countable ω-subcovers the extra requirement beyond
Menger finite powers is a splitting condition on finite blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PolarizedCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- On a T₁ ω-Lindelöf space, polarized partitions of ω-covers are
equivalent to the ω-Menger property together with splitting finite blocks. -/
theorem criterion (hc : CountableSubcover .omega X) :
    Polarized X ↔ Wins .omega .fin .sequence X ∧ Splits X :=
  ⟨fun h ↦ ⟨h.omega_menger hc, h.splits⟩, fun h ↦ sufficient h.1 h.2⟩

/-- Formulation using the Menger property in finite powers. -/
theorem criterion_powers (hc : CountableSubcover .omega X) :
    Polarized X ↔ (∀ n : ℕ, Wins .point .fin .sequence (Fin n → X)) ∧ Splits X := by
  rw [criterion hc, omega_selection_iff_fin]

end TopologyByExample.PolarizedCovers
