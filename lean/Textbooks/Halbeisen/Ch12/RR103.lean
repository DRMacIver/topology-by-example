/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 103: dual forms of 𝔞 and 𝔱

This file states Krawczyk's theorem cited in Related Result 103: every maximal almost orthogonal family of
partitions of ω has exactly 𝔠 members (the dual form of the statement about mad families). Mad families are
infinite by the book's definition, and the book introduces mao families as their dual form; the glossary
predicate `IsMaximalAlmostOrthogonal` includes that infiniteness, so the statement needs no extra hypothesis.
The claim is not proved here.

The item's other claims are not formalised: that the dual forms are absolute is a statement about forcing,
and the claim that the dual tower number is ω₁ (Carlson, via Matet) uses a notion the book does not define.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen, Related Result 103. Every maximal almost orthogonal family of partitions of `ω` has
cardinality `𝔠`. The book cites Krawczyk for this; no proof is given here. -/
def RelatedResult.maximal_almost_orthogonal_card_eq_continuum : Prop :=
  ∀ A : Set (Set (Set ℕ)), IsMaximalAlmostOrthogonal A → #A = Cardinal.continuum.{0}

end Halbeisen
