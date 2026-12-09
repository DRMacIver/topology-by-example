/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0826
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# TBE-OP-0828: punctured compact sequential spaces are not cellular-compact

Problem TBE-OP-0828 (V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
Topology 41 (2023), Problem 53, p. 111) is stated in the catalogue as follows: in ZFC, if `X` is
a compact Hausdorff sequential space and `p ∈ X` is not isolated, must `X \ {p}` fail to be
cellular-compact? The answer is yes, in ZFC: sequential spaces are countably tight
(`CompactHausdorff.sequential_countablyTight`), so this is a special case of TBE-OP-0826, which
follows from Corollary 3.3 of H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint
local `π`-bases* (preprint dated July 22, 2025; read in full) and one half of Theorem 5.53(f) of
the survey; see `TopologyByExample.OpenProblems.Solutions.TbeOp0826`. Not claimed as new; not
checked by a human.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0828.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0828

/-- **Barriga-Acosta–Dow and Tkachuk–Wilson.** For a compact Hausdorff sequential space `X` and a
non-isolated point `p`, `X \ {p}` is not cellular-compact (in ZFC). -/
theorem proved : QagtPartQ3.TkachukCompactSequentialPuncturedCellularCompactZfc := by
  intro X _ p hc ht _ hp
  exact TbeOp0826.proved X p hc ht CompactHausdorff.sequential_countablyTight hp

end TopologyByExample.OpenProblems.Solutions.TbeOp0828
