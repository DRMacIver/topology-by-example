/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.MeagreCovering

/-!
# Countably many traces for a sequence of subsets of the integers

The principle concerns a sequence of length ω₂. Each trace contains arbitrarily
late terms of the sequence. If countably many tests meet each trace, one term
of the original sequence meets every test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.SetTheory.CohenRowTraces

open CardinalCharacteristics
open scoped Cardinal Ordinal

/-- The second uncountable ordinal, viewed as a well-ordered type. -/
abbrev Index := (ω_ 2 : Ordinal.{0}).ToType

/-- For each sequence there are countably many cofinal upper bounds
that detect simultaneous hitting of any countable list of sets. -/
@[expose] def Traces : Prop :=
  ∀ A : Index → Set ℕ, ∃ L : Set (Set ℕ), L.Countable ∧
    (∀ E ∈ L, ∀ γ : Index, ∃ i > γ, A i ⊆ E) ∧
    ∀ W : ℕ → Set ℕ, (∀ E ∈ L, ∀ k, (E ∩ W k).Nonempty) →
      ∃ i, ∀ k, (A i ∩ W k).Nonempty

/-- The trace principle together with the cardinal arithmetic used to
pass from a family of representatives to a single selection. -/
@[expose] def Hypothesis : Prop :=
  Traces ∧ (𝔠 : Cardinal.{0}) = ℵ_ 2 ∧ ℵ₁ < meagreCoveringNumber

end TopologyByExample.SetTheory.CohenRowTraces
