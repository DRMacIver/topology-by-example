/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Augmented rational cycles and control of their support

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Lefschetz

/-- A cycle in the augmented singular chain complex over the rationals. -/
def IsCycle {X : Type*} [TopologicalSpace X] : ∀ n, ConcreteChain ℚ X n → Prop
  | 0, z => (Finsupp.lsum ℚ (fun _ ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ)) z : ℚ) = 0
  | n + 1, z => concreteBoundary ℚ X n z = 0

/-- Every simplex appearing with nonzero coefficient lies in the indicated open ball. -/
def Near {X : Type*} [MetricSpace X] {n : ℕ} (x : X) (r : ℝ) (z : ConcreteChain ℚ X n) : Prop :=
  ∀ s ∈ z.support, ∀ t, dist (s t) x < r

end TopologyByExample.CWComplexes.Lefschetz
