/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Main
public import TopologyByExample.Spaces.VanMill.Dimension
public import TopologyByExample.Theorems.PolishSpacesAtlasV3

/-!
# Dimension of the group and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- The countable power contains a closed copy of the Hilbert cube. -/
theorem factor_power : ¬WeaklyInfiniteDimensionalSpace (ℕ → Factor) := by
  apply PolishSpaces.piNat_not_weaklyInfiniteDimensional_of_not_totallyPathDisconnected
  intro h
  obtain ⟨x, y, hn⟩ := exists_pair_ne Factor
  exact hn (h.eq_of_joined x y (PathConnectedSpace.joined x y))

/-- The subgroup is strongly infinite-dimensional. -/
theorem not_weaklyInfiniteDimensional : ¬WeaklyInfiniteDimensionalSpace Carrier := by
  apply not_weaklyInfiniteDimensional_of_hits
    (f := (Subtype.val : Carrier → Plane)) IsInducing.subtypeVal _ factor_power
  rw [Subtype.range_val]
  exact hits

/-- The puncture remains strongly infinite-dimensional. -/
theorem Punctured.not_weaklyInfiniteDimensional :
    ¬WeaklyInfiniteDimensionalSpace Punctured := by
  apply not_weaklyInfiniteDimensional_of_hits
    (f := Subtype.val ∘ (Subtype.val : Punctured → Carrier))
    (IsInducing.subtypeVal.comp IsInducing.subtypeVal) _ factor_power
  rw [range_comp, Subtype.range_val]
  exact hits_compl (mk_le_aleph0.trans_lt aleph0_lt_continuum)

end TopologyByExample.VanMill
