/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.Solutions.Sweep29CComb
public import TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Polish witnesses from rigid spaces and products

The rigid punctured product projects onto Baire space. Its disconnection rules out
contractibility and the fixed-point property. The rigid comb attachment supplies finite
dimension and a square obstructing countable dispersion sets. Products with the plane
and with the countable power of the line supply dimension bounds independently of the
other factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PolishReuse

open PolishSpaces FrontierMined

section PuncturedProduct

open Spaces.RigidNowhereLocallyCompactPolish

/-- TBE-OP-5729. The punctured product is disconnected. -/
theorem op5729 : ¬PartialMatchRigidNowhereLocallyCompactPolishHasConnected :=
  not_preconnectedSpace

/-- TBE-OP-5731. Its disconnection rules out path connectedness. -/
theorem op5731 : ¬PartialMatchRigidNowhereLocallyCompactPolishHasPathConnected := by
  intro h
  have : PathPreconnectedSpace Space := h
  exact not_preconnectedSpace inferInstance

private theorem no_isolated : ¬HasIsolatedPoint Space := fun _ ↦
  hasIsolatedPoint_not_nowhereLocallyCompact nowhereLocallyCompactSpace

/-- TBE-OP-5361. The punctured product is rigid and fails contractibility. -/
theorem op5361 :
    PolishSpacesRowMUA3x006NotLocallyConnectedAndNotContractibleAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, fun _ ↦ op5731 contractible_pathPreconnected,
    Sweep29CRigidPolish.not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5365. Disconnectedness precludes the fixed-point property. -/
theorem op5365 :
    PolishSpacesRowMUA3x010NotLocallyConnectedAndNotFixedPointPropertyAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace,
    fun _ ↦ not_preconnectedSpace fixedPointProperty_preconnected,
    Sweep29CRigidPolish.not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5388. The punctured product is crowded and fails path connectedness. -/
theorem op5388 :
    PolishSpacesRowMUA3x035NotPathConnectedAndNotHasIsolatedPointAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, no_isolated, op5731,
    rigidSpace, separableSpace⟩

/-- TBE-OP-5406. The punctured product is crowded and disconnected. -/
theorem op5406 :
    PolishSpacesRowMUA3x054NotConnectedAndNotHasIsolatedPointAndRigid :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, not_preconnectedSpace, no_isolated,
    rigidSpace, separableSpace⟩

end PuncturedProduct

section Comb

open Spaces.RigidCompactCombAttachment

/-- TBE-OP-5412. The rigid comb attachment is weakly infinite-dimensional. -/
theorem op5412 :
    PolishSpacesRowMUA3x060NotLocallyConnectedAndRigidAndWeaklyInfiniteDimensional :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, not_locallyConnectedSpace,
    rigidSpace, separableSpace, Sweep29CComb.weaklyInfiniteDimensionalSpace⟩

/-- TBE-OP-5453. No countable set disperses the rigid comb attachment. -/
theorem op5453 :
    PolishSpacesRowMUA3x102NotLocallyConnectedAndNotHasCountableDispersionSetH78D32E :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, Sweep29CComb.not_hasCountableDispersionSet,
    not_locallyConnectedSpace, rigidSpace, separableSpace⟩

/-- TBE-OP-5507. The rigid comb attachment is countable-dimensional. -/
theorem op5507 :
    PolishSpacesRowMUA3x156NotLocallyConnectedAndRigidAndCountableDimensional :=
  ⟨Space, inferInstance, isCompletelyMetrizableSpace, Sweep29CComb.countableDimensionalSpace,
    not_locallyConnectedSpace, rigidSpace, separableSpace⟩

end Comb

/-- TBE-OP-5419. The plane supplies dimension above one and the comb obstructs
local connectedness. -/
theorem op5419 :
    PolishSpacesRowMUA4x067ConnectedAndNotLocallyConnectedAndNotDimAtMostOneAH98DBEE := by
  have := plane_finiteDimensional
  have := Sweep29CComb.finiteDimensionalSpace_combSpace
  have : CountableDimensionalSpace (ℝ × ℝ) :=
    finiteDimensional_secondCountable_regular_countableDimensional
  have : CountableDimensionalSpace CombSpace :=
    finiteDimensional_secondCountable_regular_countableDimensional
  exact ⟨(ℝ × ℝ) × CombSpace, inferInstance, inferInstance, inferInstance,
    prod_countableDimensional, prod_not_dimAtMostOne_of_left not_dimAtMostOneSpace_plane,
    fun _ ↦ CombSpace.not_locallyConnectedSpace (locallyConnectedSpace_of_prod_right (X := ℝ × ℝ)),
    inferInstance⟩

/-- TBE-OP-5485. The circle retracts from the product, which also contains a closed copy
of the countable power of the line. -/
theorem op5485 :
    PolishSpacesRowMUA4x134ConnectedAndNotContractibleAndNowhereLocallyCompacH26C540 := by
  have := realPower_nowhereLocallyCompact
  refine ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance,
    fun h ↦ circle_not_contractible (prod_contractible_iff.mp h).1,
    prod_not_countableDimensional_of_right ?_, prod_nowhereLocallyCompact_of_right,
    inferInstance⟩
  intro h
  exact not_weaklyInfiniteDimensionalSpace_realPower
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- TBE-OP-5463. The same product has infinite dimension. -/
theorem op5463 :
    PolishSpacesRowMUA4x112ConnectedAndNotContractibleAndNowhereLocallyCompacH330CBF := by
  have := realPower_nowhereLocallyCompact
  exact ⟨Circle × (ℕ → ℝ), inferInstance, inferInstance, inferInstance,
    fun h ↦ circle_not_contractible (prod_contractible_iff.mp h).1,
    prod_not_finiteDimensional_of_right not_finiteDimensionalSpace_realPower,
    prod_nowhereLocallyCompact_of_right, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.PolishReuse
