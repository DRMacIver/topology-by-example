/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Analysis.Real.Cardinality

/-!
# Local families for recording countably many continuous functions

A family on a subspace supplies uniform approximants identifiable by countably many
evaluations there. We use representatives extended to the ambient space.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

/-- Local families with specified countable sets of identifying evaluations. -/
structure Family (X A : Type) [TopologicalSpace X] where
  /-- The pieces on which we approximate. -/
  H : A → Set X
  /-- Indices for the functions on each piece. -/
  D : A → Type
  /-- Continuous representatives on the whole space. -/
  eval : ∀ a, D a → CpSpace X
  /-- Test points for each function. -/
  tests : ∀ a, D a → Set X
  /-- Countably many points suffice per function. -/
  tests_countable : ∀ a d, (tests a d).Countable
  /-- Tests belong to the designated piece. -/
  tests_sub : ∀ a d, tests a d ⊆ H a
  /-- Agreement on the tests for one function identifies it within the family. -/
  detect : ∀ a d e, EqOn (eval a d).val (eval a e).val (tests a d) → d = e
  /-- Every ambient function can be approximated on the designated piece. -/
  approx : ∀ a (r : CpSpace X) (δ : ℝ), 0 < δ →
    ∃ v, ∀ x ∈ H a, |r.val x - (eval a v).val x| ≤ δ

end TopologyByExample.OpenProblems.Resolved.PsiLift
