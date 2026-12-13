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
# TBE-OP-4882: a core-compact d-space that is not locally compact

We prove `proved : NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact`. The core-compact T₁
space that is not locally compact from TBE-OP-4888 (`TbeOp4888.proved`) is a witness: in a T₁
space the specialisation order is equality, so every nonempty directed set is a singleton and
the space is a monotone convergence space (`dSpace_of_t1Space`).

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4882

/-- There is a core-compact monotone convergence space that is not locally compact: the T₁
witness of `TbeOp4888.proved`. -/
public theorem proved : FrontierMined.NonHausdorffFrontierDSpaceCoreCompactNotLocallyCompact := by
  obtain ⟨X, t, hCore, hLoc, h₀, h₁⟩ := TbeOp4888.proved
  exact ⟨X, t, h₀, dSpace_of_t1Space, hCore, hLoc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4882
