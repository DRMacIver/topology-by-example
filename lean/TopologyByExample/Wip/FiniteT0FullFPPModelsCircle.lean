/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullFPPModelsCirclePi1
public import TopologyByExample.Slices.FiniteT0.MapSearchCode

/-!
# An eleven-point finite space with the fixed-point property that is not simply connected

The space `Pi1Cert.Examples.fppCircleElevenCode` has eleven points: an eight-point circle
(minimal points `0`–`3`, and points `4`–`7` each above two of them, forming a crown) and three
maximal points `8`, `9`, `10`, each above three of the four points `4`–`7`. Its fundamental
group is presented by `free1`, a free group of rank one
(`Pi1Cert.Examples.fppCircleElevenPi1`, `Wip/FiniteT0FullFPPModelsCirclePi1.lean`), so it is a
finite model of the circle.

This file proves that it has the fixed-point property, by a search-tree certificate produced by
`tools/finite_t0_certificates.py` and checked by `decide +kernel`. With the census of
`tools/finite_t0_fpp_models.py` (every finite T₀ space with the fixed-point property and at most
ten points is simply connected; computed, not formalised), it is a smallest finite model of the
circle with the fixed-point property.

## Main statements

* `fppCircleEleven_fixedPointProperty`: every continuous self-map has a fixed point.
* `fppCircleEleven_not_simplyConnected`: the space is not simply connected.
* `exists_card_eleven_fixedPointProperty_not_simplyConnected`: the summary.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.MapSearch.FPPModels

open Pi1Cert Pi1Cert.Examples

/-- The search problem for the fixed-point property of `fppCircleElevenCode`. -/
def fppCircleElevenMaps : Problem where
  n := 11
  downs := 1619144243387830634358412817761046529
  ups := 1329552593818292582925772072417105713
  edges := [(0, 4), (2, 4), (0, 5), (3, 5), (1, 6), (2, 6), (1, 7), (3, 7), (4, 8), (5, 8),
    (6, 8), (4, 9), (5, 9), (7, 9), (4, 10), (6, 10), (7, 10)]
  strict := false
  accepted := []
  fuel := 64

theorem fppCircleElevenMaps_matches : fppCircleElevenMaps.Matches fppCircleElevenCode = true := by
  decide +kernel

/-- The certificate of `fppCircleElevenMaps`. -/
def fppCircleElevenMapsTokens : List ℕ := [2, 8, 7, 0, 2, 8, 9, 0, 0]

/-- Every order-preserving self-map of `fppCircleElevenCode` has a fixed point. -/
theorem fppCircleEleven_orderFixedPointProperty :
    OrderFixedPointProperty fppCircleElevenCode.Space :=
  Code.orderFixedPointProperty_of_run fppCircleElevenMaps_matches
    (tokens := fppCircleElevenMapsTokens) (by decide +kernel) rfl rfl

/-- Every continuous self-map of `fppCircleElevenCode` has a fixed point. -/
theorem fppCircleEleven_fixedPointProperty : FixedPointProperty fppCircleElevenCode.Space :=
  fixedPointProperty_iff.mpr fppCircleEleven_orderFixedPointProperty

/-- `fppCircleElevenCode` is not simply connected. -/
theorem fppCircleEleven_not_simplyConnected : ¬SimplyConnectedSpace fppCircleElevenCode.Space :=
  fun h ↦ Bool.false_ne_true (fppCircleEleven_pi1Values.simplyConnected.mp h)

/-- There is an eleven-point finite T₀ space with the fixed-point property whose fundamental
group is infinite and abelian (free of rank one, `fppCircleElevenPi1`). -/
theorem exists_card_eleven_fixedPointProperty_not_simplyConnected :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : Fintype X), T0Space X ∧ Fintype.card X = 11 ∧
      FixedPointProperty X ∧ PathConnectedSpace X ∧ ¬SimplyConnectedSpace X ∧
      AbelianFundamentalGroupSpace X ∧ ¬FiniteFundamentalGroupSpace X :=
  ⟨fppCircleElevenCode.Space, inferInstance, inferInstance, inferInstance,
    by rw [FinitePoset.Code.card_space]; decide +kernel, fppCircleEleven_fixedPointProperty,
    fppCircleEleven_pathConnectedSpace, fppCircleEleven_not_simplyConnected,
    fppCircleEleven_pi1Values.abelianFundamentalGroup.mpr rfl,
    fun h ↦ Bool.false_ne_true (fppCircleEleven_pi1Values.finiteFundamentalGroup.mp h)⟩

end TopologyByExample.FinitePoset.MapSearch.FPPModels
