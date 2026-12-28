/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiPack

/-!
# Local approximants after freezing a compact piece

A local family approximates residual functions vanishing on a previously
fixed compact set. Its members are identified by a real number and countably
many evaluations. The real number will record the value at the collapsed
point before normalization.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Topology
open Cardinal hiding univ
open TopologyByExample.OpenProblems.QagtPartQ3
namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X A : Type} [TopologicalSpace X]

/-- A family for adding the piece K after H has been fixed. -/
structure Local (H K : Set X) where
  /-- Labels for the local family. -/
  D : Type
  /-- Global representatives. -/
  eval : D → CpSpace X
  /-- All representatives vanish on the old piece. -/
  zero : ∀ d x, x ∈ H → (eval d).val x = 0
  /-- Test points identifying each label. -/
  tests : D → Set X
  /-- Each label has countably many tests. -/
  tests_countable : ∀ d, (tests d).Countable
  /-- Tests lie in the newly fixed set. -/
  tests_sub : ∀ d, tests d ⊆ H ∪ K
  /-- An auxiliary real label. -/
  code : D → ℝ
  /-- Tests and the auxiliary real together determine a label. -/
  detect : ∀ d e, code d = code e → EqOn (eval d).val (eval e).val (tests d) → d = e
  /-- Approximate every residual on the new piece. -/
  approx : ∀ r : CpSpace X, (∀ x ∈ H, r.val x = 0) → ∀ δ : ℝ, 0 < δ →
    ∃ v, ∀ x ∈ K, |r.val x - (eval v).val x| ≤ δ
  /-- Every ball about a label contains enough labels, allowing countable multiplicity. -/
  packed : ∀ d (δ : ℝ), 0 < δ → #(ℕ × D) ≤ #(ℕ × {v : D //
    ∀ x ∈ K, |(eval d).val x - (eval v).val x| ≤ δ})

/-- A compact subset, to be kept fixed in subsequent steps. -/
abbrev Piece (X : Type) [TopologicalSpace X] := {H : Set X // IsCompact H}

/-- All labels available after freezing a compact subset. -/
abbrev Alphabet (K : A → Set X) (F : ∀ H : Piece X, ∀ a, Local H.val (K a))
    (H : Piece X) := Σ a, ℕ × (F H a).D

end TopologyByExample.OpenProblems.Resolved.PsiLift
