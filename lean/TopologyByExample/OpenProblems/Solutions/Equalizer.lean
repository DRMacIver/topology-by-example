/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.MEquivalenceCountableCompactness

/-!
# TBE-OP-0662. Countable compactness is invariant under M-equivalence

Thin wrapper delegating to `TopologyByExample.MEquivalenceCountableCompactness`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.Equalizer

/-- Countable compactness is an M-invariant (Huang, Theorem 1.2). -/
public theorem countablyCompact_of_mEquivalent : MEquivalencePreservesCountableCompactness :=
  MEquivalenceCountableCompactness.countablyCompactSpace_of_areMEquivalent

end TopologyByExample.OpenProblems.Solutions.Equalizer
