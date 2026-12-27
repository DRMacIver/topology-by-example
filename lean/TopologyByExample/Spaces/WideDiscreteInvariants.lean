/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Cardinals.TinyBundle008

/-!
# Weight, tightness and related cardinals of infinite powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal Cardinals Cardinals.Standard

variable (I X : Type) [Infinite I] [TopologicalSpace X] [T1Space X] [Nontrivial X]
  [SecondCountableTopology X]

/-- Finite cylinders give the upper estimate. Varying a single
coordinate witnesses the tightness obstruction. -/
theorem weight_eq : weight (I → X) = #I := by
  apply le_antisymm
  · exact weight_power_le le_rfl
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk _))
  exact (mk_le_tightness_power I X).trans
    ((tightness_le_character _).trans (character_le_weight _))

/-- Six pointwise and base invariants have the same value. -/
theorem local_eq :
    tightness (I → X) = #I ∧ character (I → X) = #I ∧ piCharacter (I → X) = #I ∧
    pseudocharacter (I → X) = #I ∧ piWeight (I → X) = #I ∧ weight (I → X) = #I := by
  have hw := weight_eq I X
  have ht := mk_le_tightness_power I X
  have hd := (coords_le_power I X).2
  have hc := (character_le_weight _).trans_eq hw
  exact ⟨le_antisymm ((tightness_le_character _).trans hc) ht,
    le_antisymm hc (ht.trans (tightness_le_character _)),
    le_antisymm ((piCharacter_le_character _).trans hc) hd.1,
    le_antisymm ((pseudocharacter_le_character _).trans hc) hd.2,
    le_antisymm ((piWeight_le_weight _).trans_eq hw) (hd.1.trans (piCharacter_le_piWeight _)),
    hw⟩

/-- The single-coordinate variations also give the lower estimate
for the three hereditary invariants. -/
theorem hereditary_eq :
    spread (I → X) = #I ∧ hereditaryDensity (I → X) = #I ∧ hereditaryLindelof (I → X) = #I := by
  have hs := (coords_le_power I X).1
  have hw := weight_eq I X
  have hd := (hereditaryDensity_le_weight _).trans_eq hw
  exact ⟨le_antisymm ((spread_le_hereditaryDensity _).trans hd) hs,
    le_antisymm hd (hs.trans (spread_le_hereditaryDensity _)),
    le_antisymm ((hereditaryLindelof_le_weight _).trans_eq hw)
      (hs.trans (spread_le_hereditaryLindelof _))⟩

end TopologyByExample.WideDiscrete
