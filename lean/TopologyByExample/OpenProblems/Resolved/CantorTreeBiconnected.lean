/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Spaces.CantorTreeBiconnected

/-!
# Metrizable biconnected examples in ZFC

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.CantorTreeBiconnected

open FrontierMined MetricZFC

/-- The metrizable question also has a separable planar witness. -/
public theorem op0700 : Vol1ZfcMetrizableBiconnectedNoDispersion :=
  ⟨Planar, inferInstance, inferInstance, inferInstance, inferInstance, planar_no_dispersion⟩

/-- The complete metric example has no dispersion point. -/
public theorem op1186 : Vol1ZfcCompletelyMetrizableBiconnectedNoDispersion :=
  ⟨Amalgam, inferInstance, inferInstance, inferInstance, inferInstance, amalgam_no_dispersion⟩

end TopologyByExample.OpenProblems.Resolved.CantorTreeBiconnected
