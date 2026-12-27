/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Theorems.PropertyDCohenCases

/-!
# The negative consistency direction of TBE-OP-3672

Apply the implication from property D to pseudonormality under the
countable test principle to the catalogue's formulation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PropertyDCohenSolution

open EncyclopediaAndHandbook Forcing.PropertyDCohen

/-- Under the countable test principle no requested counterexample exists. -/
theorem op3672_negative (h : Principle) : ¬ZfcFirstCountablePropertyDNonPseudonormal := by
  rintro ⟨X, t, hr, h₁, hf, hd, hn⟩
  have hp : PseudonormalSpace X := h.pseudonormal_iff.mpr hd
  exact hn (fun _ _ hc he hdis hc' ↦ hp.out hc' hc he hdis)

end TopologyByExample.OpenProblems.Resolved.PropertyDCohenSolution
