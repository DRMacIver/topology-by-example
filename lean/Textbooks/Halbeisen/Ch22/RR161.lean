/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 161: Cichón's diagram

Related Result 161 gathers the inequalities of Cichón's diagram: the ZFC-provable relations among twelve
cardinal characteristics attached to the meagre and the null ideals of the reals, together with two equalities
that the text says can be shown. Each drawn inequality and each equality is stated as its own proposition in the
`RelatedResult` namespace. The uniformity number and the cofinality of an ideal are defined for an arbitrary
ideal of sets of reals, as the text defines them. The covering and additivity numbers are presupposed by the
text, and the glossary has no version for ideals of reals, so they are defined here in their standard form, with
the meagre and null ideals (`realMeagreIdeal`, `realNullIdeal`). The glossary's `IsMeagreSet` and Mathlib's
`MeasureTheory.volume` supply these ideals. Every infimum and supremum here ranges over a nonempty family, so no
value is a junk value. No hypothesis is added. The diagram's arrow from the bounding number to the dominating
number is Proposition 9.1 (`Halbeisen.boundingNumber_le_dominatingNumber`) and is not restated here.

Two parts of the item are deferred and not stated here: the claim that no further inequalities among these
characteristics can be obtained in ZFC, and the consistency results about assigning values to the characteristics,
which concern forcing extensions and provability.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The meagre ideal on the reals: the subsets of `ℝ` that are meagre for the usual topology, in the glossary's
sense of `IsMeagreSet`. -/
def realMeagreIdeal : Set (Set ℝ) :=
  {A | IsMeagreSet A}

-- LOCAL DEF
/-- The null ideal on the reals: the subsets of `ℝ` of Lebesgue measure zero (Mathlib's `volume` is Lebesgue
measure on `ℝ`). -/
def realNullIdeal : Set (Set ℝ) :=
  {A | MeasureTheory.volume A = 0}

-- LOCAL DEF
/-- The uniformity number `non(I)` of an ideal `I` of sets of reals: the least cardinality of a set of reals
that does not belong to `I`. -/
noncomputable def idealNon (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ X : Set ℝ, X ∉ I ∧ Cardinal.mk X = κ}

-- LOCAL DEF
/-- The cofinality `cof(I)` of an ideal `I` of sets of reals: the least cardinality of a subfamily of `I` such
that every member of `I` is contained in some member of the subfamily. -/
noncomputable def idealCof (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ 𝒜 : Set (Set ℝ), 𝒜 ⊆ I ∧ (∀ B ∈ I, ∃ A ∈ 𝒜, B ⊆ A) ∧ Cardinal.mk 𝒜 = κ}

-- LOCAL DEF
/-- The covering number `cov(I)` of an ideal `I` of sets of reals: the least cardinality of a subfamily of `I`
whose union is the whole line. Standard form; the text uses it without defining it. -/
noncomputable def idealCov (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ 𝒜 : Set (Set ℝ), 𝒜 ⊆ I ∧ ⋃₀ 𝒜 = Set.univ ∧ Cardinal.mk 𝒜 = κ}

-- LOCAL DEF
/-- The additivity number `add(I)` of an ideal `I` of sets of reals: the least cardinality of a subfamily of `I`
whose union does not belong to `I`. Standard form; the text uses it without defining it. -/
noncomputable def idealAdd (I : Set (Set ℝ)) : Cardinal.{0} :=
  sInf {κ | ∃ 𝒜 : Set (Set ℝ), 𝒜 ⊆ I ∧ ⋃₀ 𝒜 ∉ I ∧ Cardinal.mk 𝒜 = κ}

/-- Halbeisen, Related Result 161. The covering number of the null ideal is at most the uniformity number of the
meagre ideal. -/
def RelatedResult.cov_null_le_non_meagre : Prop :=
  idealCov realNullIdeal ≤ idealNon realMeagreIdeal

/-- Halbeisen, Related Result 161. The uniformity number of the meagre ideal is at most its cofinality. -/
def RelatedResult.non_meagre_le_cof_meagre : Prop :=
  idealNon realMeagreIdeal ≤ idealCof realMeagreIdeal

/-- Halbeisen, Related Result 161. The cofinality of the meagre ideal is at most the cofinality of the null ideal. -/
def RelatedResult.cof_meagre_le_cof_null : Prop :=
  idealCof realMeagreIdeal ≤ idealCof realNullIdeal

/-- Halbeisen, Related Result 161. The cofinality of the null ideal is at most the continuum. -/
def RelatedResult.cof_null_le_continuum : Prop :=
  idealCof realNullIdeal ≤ Cardinal.continuum

/-- Halbeisen, Related Result 161. The first uncountable cardinal is at most the additivity of the null ideal. -/
def RelatedResult.aleph_one_le_add_null : Prop :=
  Cardinal.aleph 1 ≤ idealAdd realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the null ideal is at most that of the meagre ideal. -/
def RelatedResult.add_null_le_add_meagre : Prop :=
  idealAdd realNullIdeal ≤ idealAdd realMeagreIdeal

/-- Halbeisen, Related Result 161. The additivity of the meagre ideal is at most its covering number. -/
def RelatedResult.add_meagre_le_cov_meagre : Prop :=
  idealAdd realMeagreIdeal ≤ idealCov realMeagreIdeal

/-- Halbeisen, Related Result 161. The covering number of the meagre ideal is at most the uniformity number of the
null ideal. -/
def RelatedResult.cov_meagre_le_non_null : Prop :=
  idealCov realMeagreIdeal ≤ idealNon realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the null ideal is at most its covering number. -/
def RelatedResult.add_null_le_cov_null : Prop :=
  idealAdd realNullIdeal ≤ idealCov realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the meagre ideal is at most the bounding number. -/
def RelatedResult.add_meagre_le_bounding : Prop :=
  idealAdd realMeagreIdeal ≤ boundingNumber

/-- Halbeisen, Related Result 161. The bounding number is at most the uniformity number of the meagre ideal. -/
def RelatedResult.bounding_le_non_meagre : Prop :=
  boundingNumber ≤ idealNon realMeagreIdeal

/-- Halbeisen, Related Result 161. The covering number of the meagre ideal is at most the dominating number. -/
def RelatedResult.cov_meagre_le_dominating : Prop :=
  idealCov realMeagreIdeal ≤ dominatingNumber

/-- Halbeisen, Related Result 161. The dominating number is at most the cofinality of the meagre ideal. -/
def RelatedResult.dominating_le_cof_meagre : Prop :=
  dominatingNumber ≤ idealCof realMeagreIdeal

/-- Halbeisen, Related Result 161. The uniformity number of the null ideal is at most its cofinality. -/
def RelatedResult.non_null_le_cof_null : Prop :=
  idealNon realNullIdeal ≤ idealCof realNullIdeal

/-- Halbeisen, Related Result 161. The additivity of the meagre ideal is the minimum of its covering number and the
bounding number. -/
def RelatedResult.add_meagre_eq_min : Prop :=
  idealAdd realMeagreIdeal = min (idealCov realMeagreIdeal) boundingNumber

/-- Halbeisen, Related Result 161. The cofinality of the meagre ideal is the maximum of its uniformity number and
the dominating number. -/
def RelatedResult.cof_meagre_eq_max : Prop :=
  idealCof realMeagreIdeal = max (idealNon realMeagreIdeal) dominatingNumber

end Halbeisen
