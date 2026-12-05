/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.1: compact closures and pointwise bounds

The statement says that the closure of a set `A` of functions `ℕ → ℕ` is compact exactly when some single
function bounds every member of `A` pointwise. Compactness is the book's notion for subsets of the Baire
space, `IsBaireCompact` (covers by basic open sets), and the pointwise order is Lean's order on `ℕ → ℕ`.
The book's proof, which goes through finitely branching trees and König's Lemma, is not formalized here;
the statement is recorded with a `sorry` proof for the statement stage.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 29.1. The closure of a set `A` of functions in the Baire space is compact if and only if
there is one function `f₀` with `f ≤ f₀` pointwise for every `f ∈ A`. -/
theorem isBaireCompact_closure_iff_bounded (A : Set (ℕ → ℕ)) :
    IsBaireCompact (closure A) ↔ ∃ f₀ : ℕ → ℕ, A ⊆ {f | f ≤ f₀} := by
  sorry

end Halbeisen
