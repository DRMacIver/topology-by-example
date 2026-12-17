/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.NaturalsContinuumPower

/-!
# The power `ℝ^𝔠` is not completely normal

The product `ℝ^I` of continuum many copies of the real line (indexed by the unit interval `I`) is
a topological vector space, so it is contractible, hence simply connected, and its addition makes
it a topological group. It contains the power `ℕ^I` as a subspace, which is not normal by Stone's
theorem; since complete normality passes to subspaces and implies normality, `ℝ^I` is not
completely normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology unitInterval

namespace TopologyByExample

/-- The power `ℝ^I` is not completely normal: it contains the non-normal power `ℕ^I`. -/
theorem not_completelyNormalSpace_realPower : ¬ CompletelyNormalSpace (I → ℝ) := by
  intro h
  have he : IsEmbedding (fun (x : NaturalsContinuumPower) (i : I) ↦ (x i : ℝ)) :=
    IsEmbedding.piMap fun _ ↦ Nat.isClosedEmbedding_coe_real.isEmbedding
  have : CompletelyNormalSpace NaturalsContinuumPower := he.isInducing.completelyNormalSpace
  exact NaturalsContinuumPower.not_normalSpace inferInstance

end TopologyByExample
