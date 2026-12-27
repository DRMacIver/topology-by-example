/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveGroups
public import TopologyByExample.Spaces.SparseTwin018
import TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.DispersionSubspaceDimension
import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Theorems.PolishSpacesClassic1

/-!
# Large groups of the Hawaiian earring

The shrinking circles at the origin obstruct semilocal simple
connectivity. Countability of any one of three familiar groups would
restore semilocal simple connectivity by the theorems for compact
locally path connected curves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.HawaiianEarring

/-- The earring is a compact metrisable space with a countable dispersion set. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace HawaiianEarring := by
  have := PolishSpaces.hawaiianEarring_hasCountableDispersionSet
  have := PolishSpaces.smallInductiveDimensionLE_one_of_sigmaCompact_dispersion HawaiianEarring
  exact PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one

attribute [local instance] dimAtMostOneSpace

/-- Uncountability holds for every choice of base point. -/
theorem uncountable_fundamentalGroup (x : HawaiianEarring) :
    Uncountable (FundamentalGroup HawaiianEarring x) :=
  not_countable_iff.mp fun h ↦ HomotopyMore.earring
    ((semiSimple_iff_countable_fundamentalGroup_of_curve x).mpr h)

/-- The integral first homology of the Hawaiian earring is uncountable. -/
theorem uncountable_firstHomology :
    Uncountable (SingularHomology ℤ HawaiianEarring 1) :=
  not_countable_iff.mp fun h ↦ HomotopyMore.earring
    (semiSimple_iff_countable_firstHomology_of_curve.mpr h)

/-- Even with rational coefficients its first homology is uncountable. -/
theorem uncountable_rat_firstHomology :
    Uncountable (SingularHomology ℚ HawaiianEarring 1) :=
  not_countable_iff.mp fun h ↦ HomotopyMore.earring
    (semiSimple_iff_countable_rat_firstHomology_of_curve.mpr h)

/-- The fundamental group is nonabelian. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace HawaiianEarring :=
  fun _ ↦ HomotopyMore.earring (LocalHomotopy.semiSimple_of_local_no_circle
    PolishSpaces.locally_no_circle_of_abelian)

/-- In particular its fundamental group cannot be finitely generated. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬FinitelyGeneratedFundamentalGroupSpace HawaiianEarring :=
  fun h ↦ (uncountable_fundamentalGroup origin).not_countable (h.countable origin)

/-- Its integral homology is not finitely generated. -/
theorem not_finitelyGeneratedHomologySpace : ¬FinitelyGeneratedHomologySpace HawaiianEarring :=
  fun h ↦ HomotopyMore.earring (hasLocalArguments_of_fg_homology h).semiSimple

/-- The finiteness condition for a vanishing Euler characteristic fails. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace HawaiianEarring :=
  fun h ↦ HomotopyMore.earring (hasLocalArguments_of_euler_zero h).semiSimple

end TopologyByExample.HawaiianEarring
