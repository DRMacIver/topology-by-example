/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 160: the null ideal and add(N) ≤ add(M)

This file records the claims of Related Result 160, which compares the ideal N of Lebesgue null sets with
the ideal M of meagre sets. The null sets are rendered as the subsets of the reals of Lebesgue measure zero
(`nullSets`, Mathlib's `volume`), and the meagre sets are the glossary's `meagreSets` on the Baire space.
The two cardinal characteristics add(N) and add(M), the least size of a family of sets from the ideal whose
union leaves it, are local definitions used only here (`addNull`, `addMeagre`). The claims stated are that
the null sets form an ideal and that add(N) ≤ add(M), which the book credits to Bartoszyński. The book's
statements on the covering number cov(N) in forcing extensions, and its pointers to further results on
random reals, are not stated here. Nothing is proved in this file.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set MeasureTheory

-- LOCAL DEF
/-- Halbeisen, Related Result 160 (local). The ideal N of Lebesgue null subsets of the reals. new. -/
def nullSets : Set (Set ℝ) :=
  {A | volume A = 0}

-- LOCAL DEF
/-- Halbeisen, Related Result 160 (local). add(N): the least cardinality of a family of null sets whose union
is not null. new. -/
noncomputable def addNull : Cardinal.{0} :=
  sInf {κ | ∃ C ⊆ nullSets, ⋃₀ C ∉ nullSets ∧ Cardinal.mk C = κ}

-- LOCAL DEF
/-- Halbeisen, Related Result 160 (local). add(M): the least cardinality of a family of meagre subsets of the
Baire space whose union is not meagre. new. -/
noncomputable def addMeagre : Cardinal.{0} :=
  sInf {κ | ∃ C ⊆ meagreSets, ⋃₀ C ∉ meagreSets ∧ Cardinal.mk C = κ}

/-- Halbeisen, Related Result 160. The null sets form an ideal of subsets of the reals: they are closed
under subsets and countable unions, and the whole line is not null. Read as a σ-ideal, as the book's
comparison with the meagre ideal suggests (reading choice; the finite-union reading would drop the
countable-union clause). -/
def RelatedResult.nullSets_is_ideal : Prop :=
  (∀ A B : Set ℝ, A ⊆ B → B ∈ nullSets → A ∈ nullSets) ∧
    (∀ S : Set (Set ℝ), S.Countable → (∀ A ∈ S, A ∈ nullSets) → ⋃₀ S ∈ nullSets) ∧
    Set.univ ∉ nullSets

/-- Halbeisen, Related Result 160. Bartoszyński's inequality add(N) ≤ add(M) between the additivity numbers of
the null ideal and the meagre ideal. -/
def RelatedResult.addNull_le_addMeagre : Prop :=
  addNull ≤ addMeagre

end Halbeisen
