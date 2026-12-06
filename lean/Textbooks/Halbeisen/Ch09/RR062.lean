/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 62: the shattering number

This file translates Related Result 62 of Chapter 9, which collects facts about the shattering number
`𝔥` due to Balcar, Pelant and Simon. The first four claims are bounds on `𝔥` (by the cofinality of the
continuum, by `𝔟` and by `𝔰`) and its regularity; each is stated as a related result, not proved, since
the book only cites them. The fifth claim is that there are shattering families of size `𝔥`, and the
sixth is the Base Matrix Lemma, a statement that some such family, indexed by the ordinals below `𝔥`,
has a strong combinatorial property. The shattering family is the glossary's `IsShatteringFamily`, whose
members are mad families of size `𝔠` as in the book's definition; the regularity of `𝔥` is the
glossary's `IsRegularCardinal`, which also records that `𝔥` is infinite. The book's remarks about the
literature are not formalised.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 62. The shattering number is at most the cofinality of the continuum,
as proved by Balcar, Pelant and Simon (cited, not proved here). -/
def RelatedResult.shattering_number_le_cofinality_continuum : Prop :=
  shatteringNumber ≤ Ordinal.cof Cardinal.continuum.ord

/-- Halbeisen, Related Result 62. The shattering number is at most the bounding number, by a direct
argument of Balcar, Pelant and Simon (cited, not proved here). -/
def RelatedResult.shattering_number_le_bounding_number : Prop :=
  shatteringNumber ≤ boundingNumber

/-- Halbeisen, Related Result 62. The shattering number is at most the splitting number, by a result
of Balcar, Pelant and Simon (cited, not proved here). -/
def RelatedResult.shattering_number_le_splitting_number : Prop :=
  shatteringNumber ≤ splittingNumber

/-- Halbeisen, Related Result 62. The shattering number is a regular cardinal, by a result of Balcar,
Pelant and Simon (cited, not proved here). The glossary's `IsRegularCardinal` includes that the
cardinal is infinite. -/
def RelatedResult.shattering_number_regular : Prop :=
  IsRegularCardinal shatteringNumber

/-- Halbeisen, Related Result 62. There is a shattering family whose cardinality is the shattering
number, as the book states for the families it considers (cited, not proved here). -/
def RelatedResult.exists_shattering_family_of_size_shattering_number : Prop :=
  ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = shatteringNumber

/-- Halbeisen, Related Result 62 (the Base Matrix Lemma of Balcar, Pelant and Simon, cited, not proved
here). There is a shattering family `{C ξ : ξ < 𝔥}`, indexed by the ordinals below the shattering
number, such that every infinite set `X` contains some member `A` of some `C ξ` with `ξ < 𝔥`. -/
def RelatedResult.base_matrix_lemma : Prop :=
  ∃ C : Ordinal.{0} → Set (Set ℕ),
    IsShatteringFamily (C '' Set.Iio shatteringNumber.ord) ∧
      ∀ X ∈ infSubsets (Set.univ : Set ℕ), ∃ ξ < shatteringNumber.ord, ∃ A ∈ C ξ, A ⊆ X

end Halbeisen
