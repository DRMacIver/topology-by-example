/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HilbertSmith.Actions
public import TopologyByExample.OpenProblems.Solutions.HilbertSmith.Exclusion

/-!
# Excluding effective and free p-adic actions on connected manifolds

Both conclusions use the action on the given space, with the original topology.
A free action on a nonempty manifold would be effective.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.HilbertSmith

/-- TBE-OP-0028. The p-adic integers cannot act continuously and effectively. -/
theorem effective : HilbertSmithConjectureEffective :=
  effective_of_padicExclusion padicExclusion

/-- TBE-OP-0114. In particular the p-adic integers cannot act continuously and freely. -/
theorem free : HilbertSmithConjectureFree :=
  free_of_effective effective

end TopologyByExample.HilbertSmith
