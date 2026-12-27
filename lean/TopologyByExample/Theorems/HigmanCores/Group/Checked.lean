/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.LeftCheck
public import TopologyByExample.Theorems.HigmanCores.Group.OuterCheck

/-!
# Extending the four generator images

The expressions obtained by eliminating labels in the second
region also give a normalized chart when the four relations hold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

set_option maxRecDepth 6000 in
-- Verify all triangle equations on the other region.
theorem outer_realizes : outer.Realizes :=
  ⟨outer_determines.cover, by decide +kernel, by decide +kernel, by decide +kernel⟩

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
