/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Spaces.PrueferFunctionCounterexample
import TopologyByExample.Theorems.TinyBundle011

/-!
# A counterexample to necessity of concentration on finite diagonals

Use the Prüfer half-plane with all boundary lines. The pointwise
function space has a point-countable π-base, while even a single
uncountable set off a finite diagonal cannot concentrate on it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open QagtPartQ2 PrueferFunction

/-- TBE-OP-3882. The sufficient condition using concentration on
finite diagonals is not necessary for arbitrary Tychonoff domains. -/
theorem prueferFunction3882 :
    ¬ TkachukCpPointCountablePiBaseConcentratedCharacterization := by
  intro h
  let A := Set.univ (α := ℝ)
  apply no_large_family A
  apply h (Domain A) inferInstance inferInstance
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ :=
    (point_countable full_size).transfer PointwiseFunctionSpace.homeomorphSubtype
  exact ⟨B, ho, hb, hc⟩

end TopologyByExample.OpenProblems.Solutions
