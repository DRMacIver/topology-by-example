/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.RoundSuspension
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# Connectedness and local connectedness of the sphere models

Local connectedness follows from the latitude quotient and induction from the two-point sphere.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- The compactification of positive-dimensional Euclidean space is connected. -/
theorem sphereConnected (n : ℕ) : ConnectedSpace (OnePoint (Fin (n + 1) → ℝ)) := by
  infer_instance

private theorem roundLocallyConnected (n : ℕ) : LocallyConnectedSpace (Round n) := by
  induction n with
  | zero =>
    have : Finite (OnePoint (Fin 0 → ℝ)) := inferInstanceAs (Finite (Option (Fin 0 → ℝ)))
    have : Finite (Round 0) := Finite.of_injective _ (roundHomeo 0).symm.injective
    infer_instance
  | succ n ih =>
    have : LocallyPathConnectedSpace unitInterval :=
      (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
    exact (IsQuotientMap.of_surjective_continuous (surjective_latitude n)
      (continuous_latitude n)).isCoinducing.locallyConnectedSpace

/-- Every one-point compactification model of a finite-dimensional sphere is locally connected. -/
theorem sphereLocallyConnected (n : ℕ) : LocallyConnectedSpace (OnePoint (Fin n → ℝ)) := by
  have := roundLocallyConnected n
  exact (roundHomeo n).isOpenEmbedding.locallyConnectedSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
