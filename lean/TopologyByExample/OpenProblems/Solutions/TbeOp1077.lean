/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0828

/-!
# TBE-OP-1077: punctured compact Fréchet–Urysohn spaces are not cellular-compact

Problem TBE-OP-1077 (V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
Topology 41 (2023), Problem 54, p. 111) is stated in the catalogue as follows: in ZFC, if `X` is
a compact Hausdorff Fréchet–Urysohn space and `p ∈ X` is not isolated, must `X \ {p}` fail to be
cellular-compact? The answer is yes, in ZFC: Fréchet–Urysohn spaces are sequential, so this is a
special case of TBE-OP-0828 and TBE-OP-0826. Corollary 3.3 of H. Barriga-Acosta and A. Dow,
*Discrete selectivity and disjoint local `π`-bases* (preprint dated July 22, 2025; read in full)
names the Fréchet–Urysohn case explicitly; see
`TopologyByExample.OpenProblems.Solutions.TbeOp0826`. Not claimed as new; not checked by a human.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp1077.proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1077

/-- **Barriga-Acosta–Dow and Tkachuk–Wilson.** For a compact Hausdorff Fréchet–Urysohn space `X`
and a non-isolated point `p`, `X \ {p}` is not cellular-compact (in ZFC). -/
theorem proved : QagtPartQ3.TkachukCompactFrechetPuncturedCellularCompactZfc := by
  intro X _ p hc ht _ hp
  exact TbeOp0828.proved X p hc ht inferInstance hp

end TopologyByExample.OpenProblems.Solutions.TbeOp1077
