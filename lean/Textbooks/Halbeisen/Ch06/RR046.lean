/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen, Related Result 46: the Axiom of Determinacy

This file records the two claims of Related Result 46 about the Axiom of Determinacy (AD) as a possible
replacement for the Axiom of Choice. The game `𝒢_A` on a set `A` of sequences of natural numbers, strategies,
determinacy and AD itself are the glossary's notions, so the claims are stated about them directly. The first
claim is that, assuming the Axiom of Choice, some set `A` has a game that is not determined; the second is that
the Axiom of Choice is therefore incompatible with AD. Both are stated in the book's hypothesis form, with the
Axiom of Choice as the glossary proposition `ZFAx.Choice` at universe `0`, and neither is proved here.

The remaining claims of the Related Result (consequences of AD for sets of reals, ultrafilters and large
cardinals, and results on consistency strength) are not stated: the consequences of AD are vacuous in ZFC, since
AD is refutable there, and the rest concern consistency or models of set theory. The historical remarks are not
mathematical claims.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 46. Assuming the Axiom of Choice, there is a set `A` of sequences of natural
numbers such that the game with payoff set `A` is not determined. -/
def RelatedResult.choice_gives_undetermined_game : Prop :=
  ZFAx.Choice.{0} → ∃ A : Set (ℕ → ℕ), ¬ IsDetermined A

/-- Halbeisen, Related Result 46. The Axiom of Choice is incompatible with the Axiom of Determinacy: assuming
the Axiom of Choice, AD fails. -/
def RelatedResult.choice_refutes_ad : Prop :=
  ZFAx.Choice.{0} → ¬ AD

end Halbeisen
