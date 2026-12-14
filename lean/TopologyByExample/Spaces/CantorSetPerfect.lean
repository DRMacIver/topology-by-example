/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.InfiniteProductNoIsolatedPoints

/-!
# The Cantor set has no isolated points

* `TopologyByExample.CantorSet.instPerfectSpace`: the Cantor set `ℕ → Bool` has no isolated
  points, as an instance.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample

namespace CantorSet

/-- The Cantor set has no isolated points. -/
instance instPerfectSpace : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite

end CantorSet

end TopologyByExample
