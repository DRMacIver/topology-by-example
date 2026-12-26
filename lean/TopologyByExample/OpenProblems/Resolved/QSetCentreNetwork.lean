/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.QSetCentreNetwork

/-!
# Countable metacompactness with a σ-locally finite k-network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Under Martin's axiom at ℵ₁, the Q-set with a layer of centres witnesses TBE-OP-11309. -/
theorem op11309_of_maAlephOne (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) :
    FrontierMined.RankedTriple0208 :=
  ⟨QSetCentres.Space, inferInstance, QSetCentres.countablyMetacompact_of_maAlephOne hMA,
    QSetCentres.sigmaLocallyFiniteKNetwork, QSetCentres.not_submetacompact⟩

end TopologyByExample.OpenProblems.Resolved
