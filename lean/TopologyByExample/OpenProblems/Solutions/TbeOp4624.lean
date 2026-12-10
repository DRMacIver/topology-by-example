/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4624.Game
public import TopologyByExample.OpenProblems.Solutions.TbeOp4624.NoFinite
import Mathlib.Topology.Metrizable.CompletelyMetrizable

/-!
# TBE-OP-4624: the game of length `ω` does not give `S-m-C`

We prove `disproved : ¬ FedorchukCountableGameRankImpliesSMCSpace`, with `m = 2` and the
topological sum of the cubes `[0, 1]ⁿ`.

The topological sum of the finite cubes is normal and metrizable. Grid refinements win
the game, while opposite faces obstruct every finite response to a particular sequence.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4624

/-- A countable selective-screenability game rank does not imply the Smirnov property. -/
theorem disproved : ¬ QagtPartQ1.FedorchukCountableGameRankImpliesSMCSpace := by
  intro h
  apply not_smc
  exact h 2 Space le_rfl inferInstance inferInstance
    ⟨ω, by rw [← Ordinal.omega_zero, Ordinal.omega_lt_omega]; exact zero_lt_one, wins⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4624
