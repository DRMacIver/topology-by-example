/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 61: the Continuum Hypothesis

This file translates the first claim of Related Result 61 of Chapter 9: the Continuum Hypothesis is
equivalent to the real line being covered by countably many sets of rationally independent reals. The
claim is a result of Erdős and Kakutani cited by the book, so it is stated, not proved. A set of reals
is called rationally independent when no nontrivial rational linear relation holds among finitely many
distinct members of it; the glossary has no such notion, so it is a local definition here, written as
Mathlib's linear independence over `ℚ`. The book's remaining sentences are a vague remark about further
equivalents of the Continuum Hypothesis and pointers to the literature (Sierpiński, Felgner); they make
no definite claim and are not formalised. The countable family of sets is a `Set (Set ℝ)` with
`Set.Countable`, which covers both finite and countably infinite families as the book does.

The book speaks of covering all of `ℝ`, but `0` lies in no rationally independent set (`1 · 0 = 0` is a
nontrivial relation), so read literally the right-hand side would always fail. As in the standard form of
the Erdős–Kakutani theorem, the sets are required to cover the nonzero reals.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- A set of reals is rationally independent when its inclusion into `ℝ` is linearly independent
over `ℚ`, that is, no nontrivial rational linear relation holds among distinct members of it.
Local to Related Result 61; Mathlib's `LinearIndependent` is used directly. -/
def RationallyIndependentSet (X : Set ℝ) : Prop :=
  LinearIndependent ℚ (fun x : X => (x : ℝ))

/-- Halbeisen, Related Result 61. The Continuum Hypothesis holds exactly when the nonzero reals are
the union of a countable family of rationally independent sets of reals (Erdős and Kakutani, as cited
in the book). The book says the whole real line; `0` is excluded because it lies in no rationally
independent set. Stated, not proved. -/
def RelatedResult.continuum_hypothesis_iff_union_countably_many_rationally_independent : Prop :=
  CH ↔ ∃ F : Set (Set ℝ), F.Countable ∧ (∀ X ∈ F, RationallyIndependentSet X) ∧
    ({0}ᶜ : Set ℝ) = ⋃₀ F

end Halbeisen
