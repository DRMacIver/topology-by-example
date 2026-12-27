/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.WingTables

/-!
# The ten contractions on the fourth crown

Rotating the generators through three quarters of a turn gives
order isomorphisms from the representative wings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch

set_option maxRecDepth 6000 in
-- Verify the ten 95-point order isomorphisms.
theorem fourth_crown : natAll (fun i ↦ align (i + 30)) 10 = true := by decide +kernel

end TopologyByExample.FinitePoset.HigmanCores
