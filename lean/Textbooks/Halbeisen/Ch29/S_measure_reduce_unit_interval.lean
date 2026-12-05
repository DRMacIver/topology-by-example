/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.measure_reduce_unit_interval: Measures on the unit interval suffice

The item is a parenthetical remark in the chapter's historical prelude: when showing that the Continuum Hypothesis
rules out a finite, σ-additive, non-vanishing measure on all subsets of `ℝ` that is zero for points, it is enough
to look at measures on subsets of the unit interval. We formalize this as an equivalence between the existence of
such a measure on `ℝ` and the existence of one on the subsets of `Set.Icc 0 1` with the same three properties.
The two directions are both included; the reading and its alternative are recorded in the flags of the
translation record.

The notions on the unit interval (a measure on the subsets of `I`, finite, zero for points, vanishing identically)
are used only by this item, so they are local definitions: they are the glossary notions with every quantifier
restricted to subsets of `I`, and values outside `I` are ignored. The σ-additivity clause is the glossary clause
restricted to countable families of pairwise disjoint subsets of `I`. The glossary notions on all subsets of `ℝ`
(`Halbeisen.IsFiniteSigmaMeasure`, `Halbeisen.IsZeroForPoints`, `Halbeisen.VanishesIdentically`) are used unchanged.
The proof is deferred; the statement does not depend on any result of the book.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function `μ : Set ℝ → ENNReal` is σ-additive on the
subsets of `I` when the measure of a union of a countable, pairwise disjoint family of subsets of `I` is the sum of
the measures of its members. Values on sets not contained in `I` are ignored. -/
def IsSigmaAdditiveOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ (ι : Type) [Countable ι] (X : ι → Set ℝ), (∀ i, X i ⊆ I) →
    Pairwise (fun i j => Disjoint (X i) (X j)) → μ (⋃ i, X i) = ∑' i, μ (X i)

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A finite measure on the subsets of `I`: it is σ-additive on
the subsets of `I` and its value on `I` is not infinite. -/
def IsFiniteSigmaMeasureOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  IsSigmaAdditiveOn I μ ∧ μ I ≠ ⊤

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function on the subsets of `I` is zero for points of `I`
when every singleton contained in `I` has measure zero. -/
def IsZeroForPointsOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ x ∈ I, μ {x} = 0

/-- Halbeisen 29.S.measure_reduce_unit_interval (local). A function on the subsets of `I` vanishes identically on
`I` when it is zero on every subset of `I`. Non-vanishing is the negation. -/
def VanishesIdenticallyOn (I : Set ℝ) (μ : Set ℝ → ENNReal) : Prop :=
  ∀ X ⊆ I, μ X = 0

/-- Halbeisen 29.S.measure_reduce_unit_interval. It is enough to consider measures on the unit interval: there is a
finite σ-additive measure on all subsets of `ℝ` that is zero for points and does not vanish identically if and only
if there is one on the subsets of `[0, 1]` with the same three properties. -/
theorem exists_measure_real_iff_exists_measure_unit_interval :
    (∃ μ : Set ℝ → ENNReal,
        IsFiniteSigmaMeasure μ ∧ IsZeroForPoints μ ∧ ¬ VanishesIdentically μ) ↔
      (∃ ν : Set ℝ → ENNReal,
        IsFiniteSigmaMeasureOn (Icc 0 1) ν ∧ IsZeroForPointsOn (Icc 0 1) ν ∧
          ¬ VanishesIdenticallyOn (Icc 0 1) ν) := by
  sorry

end Halbeisen
