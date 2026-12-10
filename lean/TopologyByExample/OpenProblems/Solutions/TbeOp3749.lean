/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3749.Selection
public import TopologyByExample.OpenProblems.Solutions.TbeOp3749.NoWeakSelection

/-!
# A second-countable space with a selection on `[X]³` but no continuous weak selection

Hrušák and Martínez-Ruiz asked whether some second-countable Hausdorff space admits a continuous
Vietoris selection on `[X]^n` for some `n ≥ 3` but no continuous weak selection. The answer is
yes: take `X = G ∪ {(0, 1), (0, -1)}` in the plane, `G` the graph of `sin t⁻¹` over `(0, 1]`, and
`n = 3`. The space is a subspace of the plane, so it is Hausdorff and second countable; a
three-point subset has a unique point of largest first coordinate, and selecting it is
continuous; and `X` has no continuous weak selection.

The space and the selection are those of D. Buhagiar and V. Gutev, "Selections and deleted symmetric
products", Tsukuba J. Math. 41 (2017), 1–20, pp. 1–2 (see also Example 2.5 there). The source
deduces the absence of a continuous weak selection from `X` having three noncut points; the proof
given here is instead a direct argument, through the connectedness of the parameter region
`{0 < s < t ≤ 1}` and two sequences approaching `(0, 1)` and `(0, -1)`: the reference and this
argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The sine curve graph with the two points `(0, 1)` and `(0, -1)` added is a second-countable
Hausdorff space with a continuous selection on `[X]³` and no continuous weak selection. -/
theorem proved : HrusakMartinezRuizSecondCountableExactNSelectionNoWeakSelection :=
  ⟨Space, inferInstance, 3, inferInstance, inferInstance, le_rfl, hasExactNSelection,
    not_hasWeakSelection⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3749
