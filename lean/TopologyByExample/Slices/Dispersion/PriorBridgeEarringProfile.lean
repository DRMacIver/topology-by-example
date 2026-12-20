/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Disjoint
public import TopologyByExample.Slices.Dispersion.PriorBridgeEarring
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DispersionLightHomotopy
import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Slices.Dispersion.TailCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Hawaiian earring as an interval-bridge factor

The earring has both arc signs. Arbitrarily small essential circles prevent
semilocal contractibility. The countable dispersion theorem for locally
Hausdorff spaces rules out torsion in the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.PilotEarring

open Pilot LocalHomotopy PolishSpaces

/-- The earring lies in the real plane. -/
theorem dimension : CountableDimensionalSpace HawaiianEarring := by
  have := realLine_embeddableInRealLine
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

/-- Essential loops occur in every neighbourhood of the common point. -/
theorem not_semi : ¬SemiContractible HawaiianEarring :=
  fun h ↦ HomotopyMore.earring (semiSimple_of_semiContractible h)

/-- Countable dispersion in this Hausdorff space rules out fundamental-group torsion. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace HawaiianEarring := by
  have := hawaiianEarring_hasCountableDispersionSet
  have := LocallyHausdorffSpace.of_t2 (X := HawaiianEarring)
  exact MonotoneLight.torsionFree_of_locallyHausdorff

/-- The thirteen coordinates needed for an interval bridge. -/
theorem part :
    Part HawaiianEarring True True True True False True False True True True False True False :=
  ⟨inferInstance, ⟨HawaiianEarring.origin, isClosed_singleton⟩,
    iff_true_intro alphaOne_of_firstCountable, iff_true_intro inferInstance,
    iff_true_intro dimension, iff_true_intro CountablePiWeight.of_second,
    iff_false_intro not_fg, iff_true_intro hawaiianEarring_hasCountableDispersionSet,
    iff_false_intro not_semi, iff_true_intro strong_of_paracompact,
    iff_true_intro subparacompact_compact, iff_true_intro torsionFree, iff_false_intro not_first,
    iff_true_intro CompactHausdorff.secondCountable_weightAtMostContinuum,
    iff_false_intro hawaiianEarring_not_fixedPointProperty⟩

end TopologyByExample.PilotEarring

namespace TopologyByExample.Pilot

/-- The Hawaiian earring supplies infinite homology and both arc signs. -/
theorem earringArcMix :
    ArcMix True True True True False True True False True True True False True True False := by
  have := injectivelyPathConnectedSpace_of_t2_pathPreconnected (X := HawaiianEarring)
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := HawaiianEarring)
  exact ⟨HawaiianEarring, inferInstance, PilotEarring.part,
    iff_true_intro inferInstance, iff_true_intro inferInstance⟩

assert_standard_axioms earringArcMix

end TopologyByExample.Pilot
