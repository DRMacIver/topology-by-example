/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.MetricSpace.ProperSpace.Real

/-!
# Stone–Čech remainders of half-cylinders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfCylinder

/-- The half-cylinder with cross section `K`. -/
abbrev Base (K : Type) := Set.Ici (0 : ℝ) × K

/-- The Stone–Čech remainder of the half-cylinder. -/
abbrev Space (K : Type) [TopologicalSpace K] :=
  ↥((Set.range (stoneCechUnit : Base K → StoneCech (Base K)))ᶜ)

end TopologyByExample.HalfCylinder
