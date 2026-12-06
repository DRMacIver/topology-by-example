/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen, Related Result 84: pure Q-points and the dominating number

This file translates the one definite claim of Related Result 84 of Chapter 11. The book defines a pure
Q-point as a Q-point that is not a P-point; the glossary has this notion as `IsPureQPointUltrafilter`,
which includes freeness, so the free-ultrafilter condition of the book is carried by the glossary. The
claim is that the dominating number equal to `ℵ₁` yields a pure Q-point. The book attributes it to a
related result of Chapter 22, so it is stated and not proved here. The remaining material in the entry
is a motivating question, a pointer to Proposition 11.26 (a different item, not restated here), and a
consistency statement about models of set theory. The consistency statement needs a model-theoretic
framework that the formalisation does not carry, so it is recorded as a deferred part and not stated.

No degenerate-case hypothesis is added: the claim is stated exactly as the book states it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 84. If the dominating number is `ℵ₁`, then there is a pure Q-point, meaning
an ultrafilter of the kind `IsPureQPointUltrafilter` describes. Stated, not proved: the book refers to
Related Result 152 of Chapter 22 for this claim. -/
def RelatedResult.dominatingNumber_eq_aleph_one_gives_pure_q_point : Prop :=
  dominatingNumber = Cardinal.aleph 1 → ∃ U : Ultrafilter ℕ, IsPureQPointUltrafilter U

end Halbeisen
