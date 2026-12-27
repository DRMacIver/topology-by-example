/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Present
public import TopologyByExample.Theorems.HigmanCores.Group.Regions

/-!
# Reduction of the edge labels in the second region

The first attaching loop and its upper closure have trivial
labels. The four remaining generator edges suffice for all labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

set_option maxRecDepth 6000 in
-- Check the 1350 edges in the other region.
theorem outer_determines : outer.Determines :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
