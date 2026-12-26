/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.HL
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Reduction
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.GDeltaProperties

/-!
# The consistency of radiality for completely normal compact Hausdorff spaces

In the model obtained by the simultaneous promise iteration based on
Eisworth, Nyikos and Shelah, *Gently killing S-spaces*, the countable
chain condition gives hereditary Lindelöfness for these compacta. Hence
their separable members are first countable. This supplies the countable
case of the radiality reduction. The power gap handles the other case.

The certificate for the principle is `Forcing.ENS.incidenceConsistent`
in `CccIncidence.Model`.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.T5RadialModel

open FrontierMined CompactHausdorff TopologicalSpace

/-- Under the incidence principle, every completely normal compact
Hausdorff space is radial. -/
theorem op1341 (h : Forcing.IncidenceTable.Principle) : ¬ ChZfcBoundary03NotRadialAndT5 := by
  refine T5Radial.of_separation ⟨.inl h.1.1, ?_⟩
  intro X t hc ht hn hs _
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelof_of_incidence h countableChainCondition_of_separableSpace
  have : PerfectlyNormalSpace X := perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  have : FirstCountableTopology X :=
    firstCountable_of_weaklyLocallyCompact_of_gdeltaPoints gdeltaPoints_of_perfectlyNormal
  infer_instance

end TopologyByExample.OpenProblems.Resolved.T5RadialModel
