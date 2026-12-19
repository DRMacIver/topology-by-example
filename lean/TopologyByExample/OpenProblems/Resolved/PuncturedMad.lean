/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Theorems.DeletedSquareExamples
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Tkachuk's Problems 75–77 on functionally countable deleted squares

The compactifications and the matching criterion are in the main library.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
This file was refactored by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PuncturedMad

open QagtPartQ3

/-- One compact Hausdorff example simultaneously fails separability, metrizability
and the countable chain condition. -/
public theorem example_space :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      ¬ SeparableSpace X ∧ ¬ MetrizableSpace X ∧ ¬ topCellularity X ≤ Cardinal.aleph0 ∧
      IsFunctionallyCountable {p : X × X | p.1 ≠ p.2} := by
  obtain ⟨X, t, hc, ht, hs, hm, hcc, -, hf⟩ := DeletedSquare.example_space
  exact ⟨X, t, hc, ht, hs, hm, hcc, hf ℝ isClosed_diagonal.isGδ⟩

/-- Tkachuk's Problem 75, TBE-OP-0439. -/
public theorem nonmetrizable_example :
    TkachukZfcNonmetrizableCompactPuncturedSquareFuncCountable := by
  obtain ⟨X, t, hc, ht, _, hm, _, hf⟩ := example_space
  exact ⟨X, t, hc, ht, hm, hf⟩

/-- Tkachuk's Problem 76, TBE-OP-0827. -/
public theorem not_separable_implication :
    ¬ TkachukCompactPuncturedSquareFuncCountableSeparable := by
  obtain ⟨X, t, hc, ht, hn, _, _, hf⟩ := example_space
  exact fun h ↦ hn (h X hc ht hf)

/-- Tkachuk's Problem 77, TBE-OP-3184. -/
public theorem not_cellularity_implication :
    ¬ TkachukSigmaCompactPuncturedSquareFuncCountableCcc := by
  obtain ⟨X, t, hc, ht, _, _, hn, hf⟩ := example_space
  exact fun h ↦ hn (h X inferInstance inferInstance hf)

assert_standard_axioms nonmetrizable_example
assert_standard_axioms not_separable_implication
assert_standard_axioms not_cellularity_implication

end TopologyByExample.OpenProblems.Resolved.PuncturedMad
