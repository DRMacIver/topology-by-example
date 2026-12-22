/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.Theorems.DeletedSquareExamples
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A Fréchet–Urysohn compactum with functionally countable deleted square

TBE-OP-2716 is the Fréchet–Urysohn restriction of TBE-OP-0827, Problem 76 of
V. V. Tkachuk, *Cₚ-theory in 2022*, Questions and Answers in General Topology
41 (2023), p. 120. A different almost disjoint family retains the matching
property needed by the deleted square argument. Its members converge to distinct
points in the usual real line, giving the additional Fréchet–Urysohn property.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was refactored by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.PuncturedMad

/-- Separability still fails under the Fréchet–Urysohn hypothesis. -/
public theorem frechet_counterexample :
    ¬ CpTheoryAndFunctionSpaces.CompactFrechetPuncturedSquareFuncCountableSeparable := by
  obtain ⟨X, _, hc, ht, hs, -, -, hfu, hf⟩ := DeletedSquare.frechet_example_space
  exact fun h ↦ hs (h X inferInstance hc ht hfu (hf ℝ isClosed_diagonal.isGδ))

assert_standard_axioms frechet_counterexample

end TopologyByExample.OpenProblems.Resolved.PuncturedMad
