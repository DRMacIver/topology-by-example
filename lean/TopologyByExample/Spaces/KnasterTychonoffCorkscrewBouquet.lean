/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.KnasterDowkerBouquet

/-!
# The Knaster–Kuratowski bouquet over the Tychonoff corkscrew

Applying `KnasterDowkerBouquet` to the Tychonoff corkscrew yields a ZFC example of a Hausdorff,
regular, countably metacompact space with a dispersion point that is neither functionally
Hausdorff, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over the Tychonoff corkscrew. -/
abbrev KnasterTychonoffCorkscrewBouquet : Type :=
  KnasterDowkerBouquet TychonoffCorkscrew.Space

namespace KnasterTychonoffCorkscrewBouquet

/-- `KnasterTychonoffCorkscrewBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is regular. -/
theorem regularSpace : RegularSpace KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace :
    ¬FunctionallyHausdorffSpace KnasterTychonoffCorkscrewBouquet :=
  KnasterDowkerBouquet.not_functionallyHausdorffSpace_of_not
    TychonoffCorkscrew.not_functionallyHausdorffSpace

/-- `KnasterTychonoffCorkscrewBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterTychonoffCorkscrewBouquet := by
  have : CountablyMetacompactSpace TychonoffCorkscrew.Space :=
    TychonoffCorkscrew.countablyMetacompactSpace
  exact inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterTychonoffCorkscrewBouquet := by
  have : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterTychonoffCorkscrewBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterTychonoffCorkscrewBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterTychonoffCorkscrewBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterTychonoffCorkscrewBouquet

end TopologyByExample
