/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen, Related Result 143: the diamond principle yields a Suslin line

Related Result 143 records two claims: that Jensen's combinatorial principle ◇ implies the existence of a
Suslin line, and that ◇ holds in Gödel's constructible universe, so that a Suslin line exists there. Only
the first claim is stated here, as `RelatedResult.diamond_implies_suslin_line`. The second concerns an inner
model and is a deferred part of the item. The glossary has no entry for ◇, so the file defines it
(`DiamondPrinciple`) in the standard form, using the glossary's `omegaOne`. Stationarity in ω₁ is Mathlib's
`IsStationary` on the linearly ordered type of ordinals below ω₁, whose club sets are closed under suprema of
directed sets and cofinal.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The diamond principle ◇ on ω₁ (Jensen's principle, as used in the Related Result). It asserts that
there is a sequence `A α` (α < ω₁) with `A α ⊆ α`, such that for every set `X ⊆ ω₁` the set of
`α < ω₁` with `X ∩ α = A α` is stationary in ω₁. -/
def DiamondPrinciple : Prop :=
  ∃ A : Ordinal.{0} → Set Ordinal.{0},
    (∀ α < omegaOne, A α ⊆ Set.Iio α) ∧
    ∀ X : Set Ordinal.{0}, X ⊆ Set.Iio omegaOne →
      IsStationary {α : ↥(Set.Iio omegaOne) | X ∩ Set.Iio (α : Ordinal.{0}) = A α}

/-- Halbeisen, Related Result 143. If the diamond principle holds, then there is a Suslin line. -/
def RelatedResult.diamond_implies_suslin_line : Prop :=
  DiamondPrinciple → ∃ (P : Type) (_ : LinearOrder P), IsSuslinLine P

end Halbeisen
