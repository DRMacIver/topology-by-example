/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.OpenProblems.Solutions.TbeOp4888
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# TBE-OP-4884: a core-compact T_D space that is not locally compact

We prove `proved : NonHausdorffFrontierTDSpaceCoreCompactNotLocallyCompact`. The core-compact T₁
space that is not locally compact from TBE-OP-4888 (`TbeOp4888.proved`) is a witness, since in a
T₁ space every singleton is closed, hence locally closed (`tdSpace_of_t1Space`).

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4884

/-- There is a core-compact T_D space that is not locally compact: the T₁ witness of
`TbeOp4888.proved`. -/
public theorem proved : FrontierMined.NonHausdorffFrontierTDSpaceCoreCompactNotLocallyCompact := by
  obtain ⟨X, t, hCore, hLoc, h₀, h₁⟩ := TbeOp4888.proved
  exact ⟨X, t, h₀, tdSpace_of_t1Space, hCore, hLoc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4884
