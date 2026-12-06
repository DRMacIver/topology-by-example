/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 71: spectra of maximal families

This file translates the claims of Related Result 71 of Chapter 9. The spectrum of the mad families,
the set of their cardinalities, is a local definition here, since the glossary has no such notion.
The book also introduces the spectra of two other maximal families, uncountable partitions of Cantor
space into nonempty closed sets and Van Douwen families. Their definitions are local too, written
directly in terms of Mathlib's product topology on `ℕ → Fin 2` (a discrete `Fin 2` in each coordinate)
and in terms of the book's relations on functions `ℕ → ℕ`. The notion "closed under singular limits"
is not defined in the book, so it is a local definition too, using the glossary's singular cardinals.

The stated claims are: the spectrum of mad families contains the continuum, the continuum has
cofinality greater than `ω`, a spectrum of mad families has a largest member of uncountable
cofinality, and three spectra (of mad families, of partitions and of Van Douwen families) are closed
under singular limits. The claims are cited from the literature and are not proved here. The
consistency results of the related result (Hechler's realisation of spectra, the Shelah and Spinas
theorem under extra hypotheses, Brendle's singular mad families) are model constructions and are not
formalised; the closing heuristic remark makes no definite claim beyond the cited results.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- The spectrum of maximal almost disjoint families: the set of cardinalities of mad families of
subsets of `ω`. Local to Related Result 71. -/
def almostDisjointSpectrum : Set Cardinal.{0} :=
  {κ | ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = κ}

-- LOCAL DEF
/-- A partition of Cantor space `ℕ → Fin 2` into nonempty closed sets: its members are nonempty, closed
in the product topology, pairwise disjoint, and cover the whole space. Local to Related Result 71. -/
def IsClosedPartitionOfCantorSpace (P : Set (Set (ℕ → Fin 2))) : Prop :=
  (∀ x ∈ P, x.Nonempty ∧ IsClosed x) ∧ (∀ x ∈ P, ∀ y ∈ P, x ≠ y → Disjoint x y) ∧ ⋃₀ P = Set.univ

-- LOCAL DEF
/-- The spectrum of uncountable partitions of Cantor space into nonempty closed sets: the set of
cardinalities of such partitions that are not countable. Local to Related Result 71. -/
def partitionSpectrum : Set Cardinal.{0} :=
  {κ | ∃ P : Set (Set (ℕ → Fin 2)), IsClosedPartitionOfCantorSpace P ∧ ¬ P.Countable ∧ #P = κ}

-- LOCAL DEF
/-- A family of functions `ω → ω` is eventually different when distinct members agree at only finitely
many places. Local to Related Result 71. -/
def IsEventuallyDifferentFamily (F : Set (ℕ → ℕ)) : Prop :=
  ∀ f ∈ F, ∀ g ∈ F, f ≠ g → {n | f n = g n}.Finite

-- LOCAL DEF
/-- An eventually different family is maximal eventually different when no function outside it agrees
with every member of it at only finitely many places. Local to Related Result 71. -/
def IsMaximalEventuallyDifferentFamily (F : Set (ℕ → ℕ)) : Prop :=
  IsEventuallyDifferentFamily F ∧ ∀ g : ℕ → ℕ, (∀ f ∈ F, f ≠ g → {n | f n = g n}.Finite) → g ∈ F

-- LOCAL DEF
/-- A family of functions `ω → ω` is maximal with respect to infinite partial functions when every
function `p` defined on an infinite set `A` agrees with some member of the family at infinitely many
points of `A`; otherwise `p` could be added to the family while keeping it eventually different.
Local to Related Result 71. -/
def IsMaximalForInfinitePartialFunctions (F : Set (ℕ → ℕ)) : Prop :=
  ∀ A : Set ℕ, A.Infinite → ∀ p : ℕ → ℕ, ∃ f ∈ F, {n | n ∈ A ∧ f n = p n}.Infinite

-- LOCAL DEF
/-- A Van Douwen family is a family that is both maximal eventually different and maximal with respect
to infinite partial functions (the two conditions defined just above). Local to Related Result 71. -/
def IsVanDouwenFamily (F : Set (ℕ → ℕ)) : Prop :=
  IsMaximalEventuallyDifferentFamily F ∧ IsMaximalForInfinitePartialFunctions F

-- LOCAL DEF
/-- The spectrum of Van Douwen families: the set of their cardinalities. Local to Related Result 71. -/
def vanDouwenSpectrum : Set Cardinal.{0} :=
  {κ | ∃ F : Set (ℕ → ℕ), IsVanDouwenFamily F ∧ #F = κ}

-- LOCAL DEF
/-- A set `C` of cardinals is closed under singular limits when every singular cardinal that is the
supremum of the members of `C` below it belongs to `C`. The book uses the phrase without defining it;
this is the usual reading. Local to Related Result 71. -/
def IsClosedUnderSingularLimits (C : Set Cardinal.{0}) : Prop :=
  ∀ μ : Cardinal.{0}, IsSingularCardinal μ → sSup (C ∩ Set.Iio μ) = μ → μ ∈ C

/-- Halbeisen, Related Result 71. The spectrum of mad families contains the continuum. Stated, not
proved (the existence of a mad family of cardinality the continuum is a result of the chapter). -/
def RelatedResult.continuum_mem_almostDisjointSpectrum : Prop :=
  Cardinal.continuum.{0} ∈ almostDisjointSpectrum

/-- Halbeisen, Related Result 71. The continuum has cofinality greater than `ω`. Stated, not proved
(this is König's theorem). -/
def RelatedResult.continuum_cofinality_gt_aleph0 : Prop :=
  Cardinal.aleph0.{0} < Ordinal.cof.{0} (Cardinal.continuum.{0}).ord

/-- Halbeisen, Related Result 71. The spectrum of mad families has a greatest member, and that member
has uncountable cofinality; so the first assumption of Shelah and Spinas is necessary. Stated, not
proved. -/
def RelatedResult.first_assertion_necessary : Prop :=
  ∃ m : Cardinal.{0}, IsGreatest almostDisjointSpectrum m ∧ Cardinal.aleph0.{0} < Ordinal.cof.{0} m.ord

/-- Halbeisen, Related Result 71 (Hechler, Theorem 3.1). The spectrum of mad families is closed under
singular limits. Stated, not proved. -/
def RelatedResult.almostDisjointSpectrum_closed_under_singular_limits : Prop :=
  IsClosedUnderSingularLimits almostDisjointSpectrum

/-- Halbeisen, Related Result 71 (Brian, Corollary 2.7). The spectrum of uncountable partitions of
Cantor space into nonempty closed sets is closed under singular limits. Stated, not proved. -/
def RelatedResult.partitionSpectrum_closed_under_singular_limits : Prop :=
  IsClosedUnderSingularLimits partitionSpectrum

/-- Halbeisen, Related Result 71 (Schembecker, Theorem 4.1). The spectrum of Van Douwen families is
closed under singular limits. Stated, not proved. -/
def RelatedResult.vanDouwenSpectrum_closed_under_singular_limits : Prop :=
  IsClosedUnderSingularLimits vanDouwenSpectrum

end Halbeisen
