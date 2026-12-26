/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeltaSet
public import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet

/-!
# Examples separating cover properties

The selected δ-set under CH fails the γ property. The Menger example
of cardinality 𝔡 fails the Hurewicz property in ZFC.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open SelectionPrinciples

/-- The selected δ-set under CH has no γ property. -/
theorem DeltaExample.deltaSet_not_omegaGamma
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬OmegaGamma (DeltaExample.DeltaSet hCH) :=
  fun h ↦ DeltaExample.deltaSet_not_gamma hCH (selectionS1_of_omegaGamma h)

/-- The Menger set of size 𝔡 fails the Hurewicz property. -/
theorem SatSEMengerSet.not_hurewicz : ¬Hurewicz SatSEMengerSet.MengerSetSpace :=
  SatSEMengerSet.spec.2.2.2.1

end TopologyByExample
