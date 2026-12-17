/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.Spaces.TinyBundle022
public import TopologyByExample.Spaces.FanBridgeTreeLabels
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019

/-!
# A metrizable biconnected space without a dispersion point

The fan bridge tree is regular with a σ-locally finite base. The same
space has no countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

/-- The fan bridge tree answers TBE-OP-0700 in ZFC. -/
theorem fanBridgeMetric : FrontierMined.Vol1ZfcMetrizableBiconnectedNoDispersion := by
  let := FanBridgeTree.sigmaLocallyFiniteBase
  exact ⟨FanBridgeTree, inferInstance, inferInstance, metrizableSpace_of_sigmaLocallyFiniteBase,
    inferInstance, fun _ ↦ FanBridgeTree.not_hasCountableDispersionSet inferInstance⟩

end TopologyByExample.OpenProblems.Solutions
