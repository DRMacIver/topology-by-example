/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleMenger
public import TopologyByExample.Spaces.MichaelScaleProductive
public import TopologyByExample.Theorems.HurewiczPowers
public import TopologyByExample.Theorems.OmegaSelectionPowers
public import TopologyByExample.Theorems.LindelofReindex

/-!
# Productive Lindelöfness and selection from ω-covers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics CoverGames SelectionPrinciples

variable {X : Type*} [TopologicalSpace X]

/-- Productive Lindelöfness implies ω-Menger when 𝔟 = ℵ₁. -/
theorem omega_menger (hb : boundingNumber = ℵ₁) (h : ProductivelyLindelof X) :
    Wins .omega .fin .sequence X :=
  omega_selection_of_fin fun n ↦ menger hb (h.fin n)

/-- Productive Lindelöfness implies the Hurewicz property of every finite power
when 𝔡 = ℵ₁. -/
theorem omega_hurewicz (hd : dominatingNumber = ℵ₁) (h : ProductivelyLindelof X) :
    OmegaHurewicz X :=
  fun n ↦ hurewicz hd (h.fin n)

/-- At size at most ℵ₁, the ω-Menger conclusion holds in ZFC. -/
theorem omega_menger_small {Z : Type} [TopologicalSpace Z] (hz : #Z ≤ ℵ₁)
    (h : ProductivelyLindelof Z) : Wins .omega .fin .sequence Z := by
  refine omega_selection_of_fin fun n ↦ menger_small ?_ (h.fin n)
  rw [mk_arrow, mk_fin]
  simpa using (power_le_power_right hz).trans
    (power_nat_le (n := n) (aleph0_le_aleph (1 : Ordinal)))

end TopologyByExample.MichaelScale
