/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DisjointLocalPiBase.Dichotomy

/-!
# TBE-OP-0826: punctured compacta of countable tightness are not cellular-compact

Problem TBE-OP-0826 (V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
Topology 41 (2023), Problem 52, p. 111) is stated in the catalogue as follows: if `X` is a
compact Hausdorff space of countable tightness and `p ∈ X` is not isolated, must `X \ {p}` fail
to be cellular-compact? The answer is yes, in ZFC.

By one half of Theorem 5.53(f) of the survey (credited there to Tkachuk and Wilson), for a
non-isolated point `p`, if `p` has a disjoint local `π`-base then `X \ {p}` is not
cellular-compact (`DisjointLocalPiBase.not_isCellularCompact_compl_singleton`, proved here by
the agents' own argument). H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint
local `π`-bases* (preprint dated July 22, 2025; read in full), Corollary 3.3, show that every
point of a compact space of countable tightness has a countable disjoint local `π`-base, answering
Question 5.9 of Gruenhage and Tkachuk
(`DisjointLocalPiBase.hasDisjointLocalPiBase_of_countablyTightSpace`). The module docstrings of
`DisjointLocalPiBase.Basic` and `DisjointLocalPiBase.Dichotomy` say which parts follow the
sources and which are the agents' own. Not claimed as new; not checked by a human.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp0826.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.DisjointLocalPiBase

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0826

/-- **Barriga-Acosta–Dow and Tkachuk–Wilson.** For a compact Hausdorff space `X` of countable
tightness and a non-isolated point `p`, `X \ {p}` is not cellular-compact. -/
theorem proved : QagtPartQ3.TkachukCompactCountablyTightPuncturedCellularCompact := by
  intro X _ p _ _ _ hp
  exact not_isCellularCompact_compl_singleton hp (hasDisjointLocalPiBase_of_countablyTightSpace p)

end TopologyByExample.OpenProblems.Solutions.TbeOp0826
