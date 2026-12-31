/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep only the existence of a PL homeomorphism of PL spheres.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.BallPair

public section

open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem IsPLSphere.exists_isPLHomeomorphOn [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    {n : ℕ} {S : Set E} {S' : Set F} (hS : IsPLSphere n S) (hS' : IsPLSphere n S') :
    ∃ f : E → F, IsPLHomeomorphOn f S S' := by
  obtain ⟨a, ha⟩ := hS
  obtain ⟨a', ha'⟩ := hS'
  exact ⟨a' ∘ Function.invFunOn a (stdSimplexBoundary (n + 1)), ha.symm.trans ha'⟩

end DifferentialGeometry.Topology.PiecewiseLinear
