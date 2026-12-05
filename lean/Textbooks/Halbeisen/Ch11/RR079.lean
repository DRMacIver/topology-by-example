/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch09.RR063

/-!
# Halbeisen, Related Result 79: the existence and number of Ramsey ultrafilters

This file states the claims of Related Result 79 about Ramsey ultrafilters, each as a proposition with no
proof obligation. Ramsey ultrafilters are the glossary notion `IsRamseyUltrafilter`, happy families are
`IsHappyFamily`, the pseudo-intersection number is `pseudoIntersectionNumber`, the tower number is
`towerNumber` (from Related Result 63, imported), and isomorphism of ultrafilters is `IsomorphicUltrafilters`.
A family of ultrafilters "contains" a Ramsey ultrafilter when the ultrafilter's members all lie in the family.
The claims included are: under CH, each happy family includes a Ramsey ultrafilter; under CH, Ramsey
ultrafilters exist; if the pseudo-intersection number is the continuum, Ramsey ultrafilters exist; Martin's
Axiom gives a Ramsey ultrafilter (Booth's theorem; Martin's Axiom is stated in a local form, below, because the
glossary does not yet define it); and the two conditions CH and "tower number equals continuum" each yield a
family of two to the power of the continuum Ramsey ultrafilters, no two distinct members of which are isomorphic.

Not stated here: the independence of the existence of Ramsey ultrafilters from ZFC, which is a statement about
models of set theory (a deferred part); and the pointers to Proposition 11.8, Proposition 14.9 and Chapters 22,
26 and 28, which are references to other items rather than claims of this one.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Martin's Axiom, in the book's form for partial orders: for every poset `P` with the countable chain condition
(every family of pairwise incompatible elements is countable) and every family of fewer than `𝔠` dense open
subsets of `P`, some filter of `P` meets every member of the family. The glossary has no `MA` yet, so this is
a local form to be replaced by the glossary notion when it exists. -/
def MartinsAxiomLocal : Prop :=
  ∀ (P : Type) [Preorder P],
    (∀ A : Set P, (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ ∃ r, p ≤ r ∧ q ≤ r) → A.Countable) →
    ∀ D : Set (Set P), (∀ d ∈ D, IsUpperSet d ∧ IsCofinal d) → #D < Cardinal.continuum.{0} →
      ∃ G : Set P, Order.IsIdeal G ∧ ∀ d ∈ D, (G ∩ d).Nonempty

/-- Halbeisen, Related Result 79 (Booth, Theorem 4.14). Under Martin's Axiom, Ramsey ultrafilters exist. -/
def RelatedResult.ramsey_ultrafilter_exists_of_MA : Prop :=
  MartinsAxiomLocal → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 79. Under the continuum hypothesis, every happy family `E` contains a Ramsey
ultrafilter: some Ramsey ultrafilter has all of its members in `E`. -/
def RelatedResult.happy_family_contains_ramsey_ultrafilter_of_CH : Prop :=
  CH → ∀ E : Set (Set ℕ), IsHappyFamily E →
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U ∧ ∀ x : Set ℕ, x ∈ U → x ∈ E

/-- Halbeisen, Related Result 79. Under the continuum hypothesis, Ramsey ultrafilters exist. -/
def RelatedResult.ramsey_ultrafilter_exists_of_CH : Prop :=
  CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 79 (Proposition 11.8 of the book). If the pseudo-intersection number equals the
continuum, then Ramsey ultrafilters exist. -/
def RelatedResult.ramsey_ultrafilter_exists_of_pseudoIntersectionNumber_eq_continuum : Prop :=
  pseudoIntersectionNumber = Cardinal.continuum.{0} → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 79 (Keisler, under CH). Under the continuum hypothesis there is a family of
Ramsey ultrafilters of cardinality `2 ^ 𝔠` whose distinct members are not isomorphic. -/
def RelatedResult.keisler_CH_two_pow_continuum_pairwise_nonisomorphic_ramsey : Prop :=
  CH → ∃ F : Set (Ultrafilter ℕ), #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
    (∀ U ∈ F, IsRamseyUltrafilter U) ∧
      ∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicUltrafilters U V

/-- Halbeisen, Related Result 79 (Blass). If the tower number equals the continuum, then there is a family of
Ramsey ultrafilters of cardinality `2 ^ 𝔠` whose distinct members are not isomorphic. -/
def RelatedResult.blass_towerNumber_eq_continuum_two_pow_continuum_pairwise_nonisomorphic_ramsey : Prop :=
  towerNumber = Cardinal.continuum.{0} →
    ∃ F : Set (Ultrafilter ℕ), #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      (∀ U ∈ F, IsRamseyUltrafilter U) ∧
      ∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicUltrafilters U V

end Halbeisen
