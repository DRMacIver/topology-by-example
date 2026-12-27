/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCp
public import TopologyByExample.OpenProblems.Resolved.LadderGuess

/-!
# A nonmetrizable Sokolov compactum with small point-finite families in `C_p(X)`

V. V. Tkachuk asked whether a compact Sokolov space `X` is metrizable if every point-finite family
of nonempty open subsets of `C_p(X)` is countable. Under the diamond principle the answer is
negative: the one-point compactification of the locally compact space of a guessing ladder of
tuples on `ω₁ × ℕ` is a counterexample. The Sokolov property comes from the stationary set of
trivial levels, an idea of G. A. Sokolov.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CptLadderSpace

open QagtPartQ2

/-- **TBE-OP-3450, consistency of a negative answer.** Under `◇` there is a compact Sokolov space
`X` which is not metrizable, although every point-finite family of nonempty open subsets of
`C_p(X)` is countable. -/
theorem op3450_of_diamond : OrdinalCombinatorics.Diamond →
    ¬TkachukSokolovCompactCpPointFiniteOpenCountableMetrizable := by
  intro hd h
  obtain ⟨L, hL, hG⟩ := exists_ladder hd
  exact not_metrizableSpace (h (OnePoint (Space L)) inferInstance inferInstance (isSokolovSpace hL)
    (countable_of_pointFinite hG))

end TopologyByExample.OpenProblems.Resolved.CptLadderSpace
