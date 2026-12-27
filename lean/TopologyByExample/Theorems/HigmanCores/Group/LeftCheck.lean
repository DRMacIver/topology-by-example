/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Present
public import TopologyByExample.Theorems.HigmanCores.Group.Regions

/-!
# Reduction of the first wing's edge labels

The rank ordering eliminates the labels on the first wing.
The four closing faces give the relations on the four readings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

set_option maxRecDepth 6000 in
-- Check the 456 edges of the original first wing.
theorem left_determines : left.Determines :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
