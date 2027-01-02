/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroEmbedding
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Series

/-!
# The initial Cohen embedding in an iteration of colored products

The initial relation of every series meets the conditions for the
complete embedding, independently of the later rule for colors.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds.Series

open Forcing Forcing.TransitiveModel Atoms

variable {M : CTM.{u}} {I L : ZFSet.{u}} {hi : I ∈ M.carrier} {hl : L ∈ M.carrier}
  {θ : Rule.{u}} {ξ : ℕ → ZFSet.{u}} (J : Series hi hl θ ξ)

/-- The book starts with the coded Cohen order. -/
theorem start : Zero.Start (frame hi hl) hi J.mem J.func
    (omega_subset_aleph1In ZFSet.omega_zero) where
  codes _ := Zero.code_mem hi hl
  good := J.good _ (omega_subset_aleph1In ZFSet.omega_zero)
  eval _ := J.zero _ rfl

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds.Series
