/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The Stone–Čech remainder of the natural numbers

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- The Stone–Čech remainder `ℕ* = βℕ \ ℕ`, realized as the subspace of free ultrafilters on
`ℕ` inside `Ultrafilter ℕ`. -/
abbrev BetaNatRemainder : Type :=
  {U : Ultrafilter ℕ // IsFreeUltrafilter U}

end TopologyByExample.OpenProblems
