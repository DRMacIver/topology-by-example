/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreLower
public import TopologyByExample.Spaces.WeakProductMetric
public import TopologyByExample.Cardinals.StandardOrdinals

/-!
# Nine cardinal functions of mixed weak powers with separable factors

All nine take the cardinality of the index set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Cardinal Cardinals

variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G] [Infinite I]
  [MetrizableSpace G] [SeparableSpace G]

theorem weight_eq_index : weight (Mixed G L) = #I := by
  have := factor_metrizable (G := G)
  have := factor_separable (G := G)
  let := pseudoMetrizableSpaceUniformity (Factor G)
  have := pseudoMetrizableSpaceUniformity_countably_generated (Factor G)
  have := UniformSpace.secondCountable_of_separable (Factor G)
  exact le_antisymm ((weight_subtype_le _).trans
    (Standard.weight_power_le le_rfl
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le (aleph0_le_mk I))))
    (index_density.trans (density_le_weight _))

theorem weight_at_most_continuum (h : #I = 𝔠) : WeightAtMostContinuum (Mixed G L) :=
  weight_le_continuum_iff.mp (weight_eq_index.trans h).le

theorem cardinal_profile [Nontrivial G] :
    density (Mixed G L) = #I ∧ spread (Mixed G L) = #I ∧ hereditaryDensity (Mixed G L) = #I ∧
    hereditaryLindelof (Mixed G L) = #I ∧ character (Mixed G L) = #I ∧
    piCharacter (Mixed G L) = #I ∧ pseudocharacter (Mixed G L) = #I ∧
    piWeight (Mixed G L) = #I ∧ weight (Mixed G L) = #I := by
  have hw := weight_eq_index (G := G) (L := L)
  obtain ⟨hs, hp, hq⟩ := index_lower (G := G) (L := L)
  have hd := (hereditaryDensity_le_weight _).trans_eq hw
  have hc := (character_le_weight _).trans_eq hw
  exact ⟨le_antisymm ((density_le_weight _).trans_eq hw) index_density,
    le_antisymm ((spread_le_hereditaryDensity _).trans hd) hs,
    le_antisymm hd (hs.trans (spread_le_hereditaryDensity _)),
    le_antisymm ((hereditaryLindelof_le_weight _).trans_eq hw)
      (hs.trans (spread_le_hereditaryLindelof _)),
    le_antisymm hc (hp.trans (piCharacter_le_character _)),
    le_antisymm ((piCharacter_le_character _).trans hc) hp,
    le_antisymm ((pseudocharacter_le_character _).trans hc) hq,
    le_antisymm ((piWeight_le_weight _).trans_eq hw) (hp.trans (piCharacter_le_piWeight _)), hw⟩

end TopologyByExample.WeakProduct.Switch
