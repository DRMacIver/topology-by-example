/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.CountableCompactnessLEquivalence

/-!
# TBE-OP-0159 and TBE-OP-1079. Countable compactness fails to be an l-invariant

Thin wrapper delegating to `TopologyByExample.CountableCompactnessLEquivalence`.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.Averages

/-- TBE-OP-0159. Linear equivalence need not preserve countable compactness. -/
public theorem not_lInvariant : ¬ TkachukCpVol4.LEquivPreservesCountablyCompact := by
  intro h
  obtain ⟨X, Y, _, _, hTX, hTY, hc, hn, hl, -⟩ :=
    CountableCompactnessLEquivalence.exists_countablyCompact_not_lEquivalent_and_bounded
  exact hn (h X Y hTX hTY hc hl)

/-- TBE-OP-1079. The same counterexample works for bounded functions. -/
public theorem not_boundedInvariant :
    ¬ QagtPartQ3.TkachukCpBoundedLinHomeoPreservesCountablyCompact := by
  intro h
  obtain ⟨X, Y, _, _, hTX, hTY, hc, hn, -, hb⟩ :=
    CountableCompactnessLEquivalence.exists_countablyCompact_not_lEquivalent_and_bounded
  exact hn (h X Y hTX hTY hb hc)

end TopologyByExample.OpenProblems.Solutions.Averages
