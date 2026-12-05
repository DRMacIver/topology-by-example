/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen 5.S.ch_subsets_of_reals: the Continuum Hypothesis and subsets of the reals

The item observes that, provided the continuum `𝔠 = 2^ℵ₀` is an aleph, the Continuum Hypothesis `CH`
(`ℵ₁ = 𝔠`) is equivalent to the statement that every set of reals is either countable or has cardinality
`𝔠`. The Lean statement takes the hypothesis that `𝔠` is an aleph as an explicit assumption, takes
"countable" in the book's sense as `Set.Countable`, and writes cardinalities as `Cardinal.mk` in
universe `0`. The hypothesis is not used by the argument, since the statement is a ZFC fact in this
formalization. The proof compares the cardinality of a set of reals with `ℵ₁` and `𝔠`: an uncountable
set of reals has cardinality at least `ℵ₁`, and every set of reals has cardinality at most `𝔠`. Under
the Continuum Hypothesis these bounds coincide. Conversely, a subset of the reals of cardinality `ℵ₁`
exists, since `ℵ₁ ≤ 𝔠`; it is not countable, so the dichotomy forces `ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 5.S.ch_subsets_of_reals. If the continuum is an aleph, then the Continuum Hypothesis holds
exactly when every set of reals is countable or has cardinality equal to the continuum. -/
theorem ch_iff_subsets_of_reals_countable_or_continuum
    (h : IsAleph Cardinal.continuum.{0}) :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.continuum.{0} := by
  -- The argument below is a ZFC argument and does not use the hypothesis that the continuum is an aleph.
  -- The binding is referenced here only so that the unused-variable linter stays quiet.
  have _hAleph : IsAleph Cardinal.continuum.{0} := h
  constructor
  · intro hCH A
    unfold CH at hCH
    by_cases hA : A.Countable
    · exact Or.inl hA
    · right
      have hlow : Cardinal.aleph 1 ≤ Cardinal.mk A :=
        Cardinal.aleph_one_le_iff.2 (Cardinal.aleph0_lt_mk_iff.2 ⟨hA⟩)
      have hup : Cardinal.mk A ≤ Cardinal.continuum.{0} := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_set_le A
      refine le_antisymm hup ?_
      rw [← hCH]
      exact hlow
  · intro H
    unfold CH
    have hle : Cardinal.aleph 1 ≤ Cardinal.mk (Set.univ : Set ℝ) := by
      rw [Cardinal.mk_univ, Cardinal.mk_real]
      exact Cardinal.aleph_one_le_continuum
    obtain ⟨p, -, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 hle
    rcases H p with hc | hc
    · have hcount := Cardinal.mk_le_aleph0_iff.2 hc
      rw [hp] at hcount
      exact absurd hcount (not_le.2 Cardinal.aleph0_lt_aleph_one)
    · exact hp.symm.trans hc

end Halbeisen
