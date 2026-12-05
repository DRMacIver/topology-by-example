/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.26: a Q-point that is not a P-point from countably many Ramsey ultrafilters

The item says that a family of Ramsey ultrafilters on `ω`, of countably infinite size and with no two members
isomorphic, forces the existence of a Q-point that fails to be a P-point. The family is a set `R` of
ultrafilters on `ω`. Pairwise non-isomorphism means that distinct members of `R` are not related by `IsomorphicUltrafilters` (`≡_RK`).
The conclusion asks for an ultrafilter that is a Q-point (`IsQPointUltrafilter`) and not a P-point
(`IsPPointUltrafilter`).

"Countably many" here means countably infinite: the family is taken with `R.Countable` and `R.Infinite`. This is
a degenerate-case hypothesis. The book's proof indexes the family by `ω`, and the consistency remark preceding the
item is about an infinite supply of such ultrafilters. For the empty family the
literal reading would give, with no hypothesis at all, a Q-point that is not a P-point; that cannot be proved
(it fails in some models of set theory), so the finite case is excluded. No Mathlib
counterpart is used.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 11.26. Given a countably infinite collection of Ramsey ultrafilters on `ω` that are mutually
non-equivalent under the Rudin–Keisler isomorphism, some Q-point on `ω` fails to be a P-point. -/
theorem exists_qPoint_not_pPoint_of_countably_many_ramsey_ultrafilters
    (R : Set (Ultrafilter ℕ)) (hcount : R.Countable) (hinf : R.Infinite)
    (hramsey : ∀ U ∈ R, IsRamseyUltrafilter U)
    (hnonisom : ∀ U ∈ R, ∀ V ∈ R, U ≠ V → ¬ IsomorphicUltrafilters U V) :
    ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U ∧ ¬ IsPPointUltrafilter U := by
  sorry

end Halbeisen
