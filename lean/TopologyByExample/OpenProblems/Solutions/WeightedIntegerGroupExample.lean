/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.QuasicomponentPairs

/-!
# A totally disconnected group with a nonsingleton quasicomponent

In the group of integer vectors with real weights the coordinate maps
separate components, but a clopen set cannot separate the integer points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.WeightedIntegerGroupExample

open FrontierMined

/-- The weighted integer group is totally disconnected but not totally separated. -/
theorem op10912 : Curated100Frontier10912 :=
  (by
    exact ⟨WeightedIntegerGroup.Space, inferInstance, WeightedIntegerGroup.group,
      WeightedIntegerGroup.disconnected, fun _ ↦ WeightedIntegerGroup.not_connectedQuasicomponents
        ConnectedQuasicomponents.of_totallySeparated⟩)

end TopologyByExample.OpenProblems.Solutions.WeightedIntegerGroupExample
