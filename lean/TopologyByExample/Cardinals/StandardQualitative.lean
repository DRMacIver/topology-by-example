/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardRules
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.StandardArens
public import TopologyByExample.Cardinals.Bridges
public import TopologyByExample.Cardinals.CountableSpread

/-!
# Countability consequences of bounds on standard classes

In scattered spaces, countable tightness controls local π-bases and
countable spread controls hereditary separability. In compact Hausdorff
spaces, a countable network suffices for a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

universe u

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics

theorem aleph_one_le_dominating : ℵ₁ ≤ dominatingNumber :=
  aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber)

variable {X : Type u} [TopologicalSpace X]

theorem countablePiCharacter_of_scattered [ScatteredSpace X] [CountablyTightSpace X] :
    CountablePiCharacter X :=
  piCharacter_eq_aleph0_iff.mp (le_antisymm
    ((piCharacter_le_tightness_of_scattered X).trans_eq
      (tightness_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_piCharacter X))

theorem hereditarilySeparable_of_scattered [ScatteredSpace X] [CountableSpread X] :
    HereditarilySeparableSpace X :=
  hereditaryDensity_countable_iff.mp (le_antisymm
    ((hereditaryDensity_le_spread_of_scattered X).trans_eq
      (spread_eq_aleph0_iff.mpr inferInstance)) (aleph0_le_hereditaryDensity X))

theorem secondCountable_of_compact [CompactSpace X] [T2Space X] [CountableNetwork X] :
    SecondCountableTopology X :=
  weight_eq_aleph0_iff.mp ((weight_eq_networkWeight_of_compact X).trans
    (networkWeight_eq_aleph0_iff.mpr inferInstance))

theorem mk_le_continuum_of_almostDiscrete [AlmostDiscreteSpace X] (h : density X ≤ 𝔠) :
    #X ≤ (𝔠 : Cardinal.{u}) :=
  (mk_le_card X).trans ((card_le_cellularity_of_almostDiscrete X).trans
    ((cellularity_le_density X).trans h))

end TopologyByExample.Cardinals.Standard
