/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Topology
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff

/-!
# The exclusion for TBE-OP-4841

The trace principle implies the conclusion of Dow (1997), Theorem 1.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.RadialTraces

open FrontierMined

/-- Under the trace principle there is no separable radial compact Hausdorff
space failing the Fréchet–Urysohn property. -/
theorem op4841 : Dow.TracePrinciple → ¬ ChFrontier40SeparableAndNotFuAndRadial := by
  rintro h ⟨X, _, _, _, _, hf, _⟩
  exact hf (Dow.frechet h)

end TopologyByExample.OpenProblems.Resolved.RadialTraces
