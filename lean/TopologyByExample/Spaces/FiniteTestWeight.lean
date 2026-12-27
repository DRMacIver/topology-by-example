/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestCharacter

/-!
# Weights and local invariants of finite test spaces

The character and tightness depend only on the number of tests. The
weight and π-weight also account for the whole alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal Cardinals

variable (D : Data)

open Space

theorem character_eq [Nonempty D.Y] : character D.Space = D.length :=
  D.character_upper.antisymm (D.tightness_lower.trans (tightness_le_character _))

theorem tightness_eq [Nonempty D.Y] : tightness D.Space = D.length :=
  ((tightness_le_character _).trans D.character_upper).antisymm D.tightness_lower

variable [Nonempty D.I] [Nonempty D.K]

theorem weight_eq : weight D.Space = D.width := by
  refine le_antisymm ((weight_le_max_card_character _).trans (max_le D.card_eq.le ?_))
    (D.density_eq.ge.trans (density_le_weight _))
  exact D.character_upper.trans (max_le_max_left _ (le_max_left _ _))

theorem piWeight_eq : piWeight D.Space = D.width :=
  ((piWeight_le_weight _).trans D.weight_eq.le).antisymm
    (D.density_eq.ge.trans (density_le_piWeight _))

theorem small_weight (h : D.width ≤ 𝔠) : WeightAtMostContinuum D.Space :=
  weight_le_continuum_iff.mp (D.weight_eq.le.trans h)

theorem large_weight (h : 𝔠 < D.width) : ¬ WeightAtMostContinuum D.Space :=
  fun hw ↦ h.not_ge (D.weight_eq.ge.trans (weight_le_continuum_iff.mpr hw))

theorem large_density (h : 𝔠 < D.width) : ¬ density D.Space ≤ 𝔠 :=
  fun hd ↦ h.not_ge (D.density_eq.ge.trans hd)

end TopologyByExample.FiniteTests.Data
