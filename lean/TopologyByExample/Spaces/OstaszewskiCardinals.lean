/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OstaszewskiSpace
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Cardinals.TinyBundle005
import TopologyByExample.Cardinals.Inequalities

/-!
# Cardinal functions of Ostaszewski’s space

Hereditary separability and first countability control the small invariants.
Non-Lindelöfness forces network weight and weight up to the size of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Ostaszewski

open Cardinal Cardinals TopologicalSpace

variable (h : OrdinalCombinatorics.Diamond)

theorem card_eq : card (OstaszewskiSpace h) = ℵ₁ := by
  unfold Cardinals.card
  rw [cardinal_ostaszewskiSpace h, max_eq_right aleph0_lt_aleph_one.le]

theorem character_eq : character (OstaszewskiSpace h) = ℵ₀ :=
  character_eq_aleph0_iff.mpr inferInstance

theorem hereditaryDensity_eq : hereditaryDensity (OstaszewskiSpace h) = ℵ₀ :=
  hereditaryDensity_eq_aleph0_iff.mpr HereditarilySeparableSpace.out

theorem density_eq : density (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((density_le_hereditaryDensity _).trans (hereditaryDensity_eq h).le)
    (aleph0_le_density _)

theorem spread_eq : spread (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((spread_le_hereditaryDensity _).trans (hereditaryDensity_eq h).le)
    (aleph0_le_spread _)

theorem extent_eq : extent (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((extent_le_spread _).trans (spread_eq h).le) (aleph0_le_extent _)

theorem cellularity_eq : cellularity (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((cellularity_le_density _).trans (density_eq h).le) (aleph0_le_cellularity _)

theorem piCharacter_eq : piCharacter (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((piCharacter_le_character _).trans (character_eq h).le) (aleph0_le_piCharacter _)

theorem pseudocharacter_eq : pseudocharacter (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((pseudocharacter_le_character _).trans (character_eq h).le)
    (aleph0_le_pseudocharacter _)

theorem piWeight_eq : piWeight (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((piWeight_le_max_density_character _).trans
    (max_le (density_eq h).le (character_eq h).le)) (aleph0_le_piWeight _)

theorem tightness_eq : tightness (OstaszewskiSpace h) = ℵ₀ :=
  le_antisymm ((tightness_le_character _).trans (character_eq h).le) (aleph0_le_tightness _)

theorem lindelofDegree_eq : lindelofDegree (OstaszewskiSpace h) = ℵ₁ :=
  le_antisymm ((lindelofDegree_le_card _).trans (card_eq h).le) (aleph_one_le_iff.mpr
    ((aleph0_le_lindelofDegree _).lt_of_ne fun e ↦
      not_lindelof h (lindelofDegree_eq_aleph0_iff.mp e.symm)))

theorem hereditaryLindelof_eq : hereditaryLindelof (OstaszewskiSpace h) = ℵ₁ :=
  le_antisymm ((hereditaryLindelof_le_card _).trans (card_eq h).le)
    ((lindelofDegree_eq h).ge.trans (lindelofDegree_le_hereditaryLindelof _))

theorem networkWeight_eq : networkWeight (OstaszewskiSpace h) = ℵ₁ :=
  le_antisymm ((networkWeight_le_card _).trans (card_eq h).le)
    ((lindelofDegree_eq h).ge.trans (lindelofDegree_le_networkWeight _))

theorem weight_eq : weight (OstaszewskiSpace h) = ℵ₁ :=
  le_antisymm ((weight_le_max_card_character _).trans
    (max_le (card_eq h).le ((character_eq h).le.trans aleph0_lt_aleph_one.le)))
    ((lindelofDegree_eq h).ge.trans (lindelofDegree_le_weight _))

end TopologyByExample.Ostaszewski
