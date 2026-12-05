/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen, Related Result 73: Banach space consequences of independent and almost disjoint families

This file states, without proof, the claims that the closing remarks of Chapter 9 make about Banach spaces.
The spaces `ℓ_p(X)` are Mathlib's `lp (fun _ : X => ℝ) p` (real scalars); the exponent `∞` is `(⊤ : ENNReal)`,
whose elements are the bounded real functions with the supremum norm. The phrase "isomorphic copy" is
rendered by `ContainsIsomorphicCopy`: a continuous linear map that is bounded below, which makes its image a
closed subspace isomorphic to the copied space. The index sets of `ℓ_p(2^κ)` are taken to be arbitrary types
of cardinality `2^κ`, since the claims depend only on the cardinality. The independence and almost disjointness
notions of the glossary are stated for subsets of `ω`; their analogues for an arbitrary type `X` are defined
here as `IsIndependentFamilyOn` and `IsAlmostDisjointFamilyOn`.

The book works with an infinite cardinal `κ` throughout these remarks. For the three claims about
`ℓ_∞(κ)` and `c_0(κ)` that need it, the index type is assumed infinite (see the flags): for finite `κ` the
literal statements are false or trivial. The consistency statement and the pointer to an analytic proof in the
literature are not stated.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

open scoped Cardinal

-- LOCAL DEF
/-- An independent family of subsets of an arbitrary type `X`. This is the analogue of the glossary's
independence for families in `[ω]^ω`: for disjoint finite subfamilies `I₀` and `J₀`, the set of points in every
member of `I₀` and in no member of `J₀` is infinite, as in the book's definition. -/
def IsIndependentFamilyOn {X : Type u} (I : Set (Set X)) : Prop :=
  (∀ x ∈ I, x.Infinite) ∧
    ∀ I₀ J₀ : Finset (Set X), (I₀ : Set (Set X)) ⊆ I → (J₀ : Set (Set X)) ⊆ I → Disjoint I₀ J₀ →
      ((⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ).Infinite

-- LOCAL DEF
/-- An almost disjoint family on an arbitrary type `X`, in the book's reading for a cardinal `κ = #X`: every
member has cardinality `κ`, and distinct members meet in a set of cardinality less than `κ`. For `X = ω` this
is the glossary's almost disjointness of infinite subsets of `ω`. -/
def IsAlmostDisjointFamilyOn {X : Type u} (A : Set (Set X)) : Prop :=
  (∀ x ∈ A, #x = #X) ∧ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → #(x ∩ y : Set X) < #X

-- LOCAL DEF
/-- A normalised Hamel basis of a real normed space: a linearly independent spanning set all of whose members
have norm one. -/
def IsNormalisedHamelBasis {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] (B : Set E) : Prop :=
  LinearIndependent ℝ (fun b : B => (b : E)) ∧ Submodule.span ℝ B = ⊤ ∧ ∀ b ∈ B, ‖b‖ = 1

-- LOCAL DEF
/-- `Y` has an isomorphic copy inside `X`: some continuous linear map from `Y` to `X` is bounded below, so it is
an isomorphism of `Y` onto a closed subspace of `X`. -/
def ContainsIsomorphicCopy (Y X : Type*) [NormedAddCommGroup Y] [NormedSpace ℝ Y] [NormedAddCommGroup X]
    [NormedSpace ℝ X] : Prop :=
  ∃ T : Y →L[ℝ] X, ∃ c : ℝ, 0 < c ∧ ∀ y : Y, c * ‖y‖ ≤ ‖T y‖

-- LOCAL DEF
/-- A bounded function on `X` belongs to `c_0(X)` when it tends to zero along the cofinite filter, that is,
when for every positive `ε` only finitely many values have absolute value at least `ε`. -/
def IsInC0 {X : Type u} (f : lp (fun _ : X => ℝ) (⊤ : ENNReal)) : Prop :=
  Filter.Tendsto (fun α => (f : X → ℝ) α) Filter.cofinite (nhds 0)

/-- Halbeisen, Related Result 73. For every infinite type `X` there is an independent family on `X` of
cardinality `2 ^ #X`. This is Hausdorff's generalisation of the independent families on `ω`. -/
def RelatedResult.independent_families_of_size_two_pow : Prop :=
  ∀ X : Type u, Infinite X → ∃ I : Set (Set X), IsIndependentFamilyOn I ∧ #I = 2 ^ #X

/-- Halbeisen, Related Result 73. If `X` is infinite and `ι` has cardinality `2 ^ #X`, then `ℓ_1(ι)` has an
isomorphic copy inside `ℓ_∞(X)`. -/
def RelatedResult.linf_contains_l1_of_card_two_pow : Prop :=
  ∀ (X ι : Type u), Infinite X → #ι = 2 ^ #X →
    ContainsIsomorphicCopy (lp (fun _ : ι => ℝ) (1 : ENNReal)) (lp (fun _ : X => ℝ) (⊤ : ENNReal))

/-- Halbeisen, Related Result 73. If `X` is infinite and `ι` has cardinality `2 ^ #X`, then `ℓ_2(ι)` has an
isomorphic copy inside the dual space of `ℓ_∞(X)`. The source of this claim is cited in the book, not proved
there. -/
def RelatedResult.dual_linf_contains_l2_of_card_two_pow : Prop :=
  ∀ (X ι : Type u), Infinite X → #ι = 2 ^ #X →
    ContainsIsomorphicCopy (lp (fun _ : ι => ℝ) (2 : ENNReal))
      (StrongDual ℝ (lp (fun _ : X => ℝ) (⊤ : ENNReal)))

/-- Halbeisen, Related Result 73. There is an almost disjoint family of infinite subsets of `ω` whose
cardinality is the continuum. This restates an earlier construction. -/
def RelatedResult.almost_disjoint_family_of_continuum_size : Prop :=
  ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ #A = Cardinal.continuum

/-- Halbeisen, Related Result 73. For every infinite type `X` there is an almost disjoint family on `X` (members of
cardinality `#X`, distinct members meeting in sets of smaller cardinality) whose cardinality exceeds `#X`. -/
def RelatedResult.almost_disjoint_family_above_cardinal : Prop :=
  ∀ X : Type u, Infinite X → ∃ A : Set (Set X), IsAlmostDisjointFamilyOn A ∧ #X < #A

/-- Halbeisen, Related Result 73. Let `E` be an infinite dimensional real Banach space of cardinality `κ`. Then
there is a family of more than `κ` normalised Hamel bases of `E`, any two of which meet in a set of cardinality
less than `κ` (pairwise almost disjoint). -/
def RelatedResult.many_almost_disjoint_normalised_hamel_bases : Prop :=
  ∀ (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E], ¬ FiniteDimensional ℝ E →
    ∀ κ : Cardinal.{u}, #E = κ → ∃ Bs : Set (Set E), (∀ B ∈ Bs, IsNormalisedHamelBasis B) ∧
      (∀ B ∈ Bs, ∀ B' ∈ Bs, B ≠ B' → #(B ∩ B' : Set E) < κ) ∧ κ < #Bs

/-- Halbeisen, Related Result 73. The elements of `ℓ_∞(X)` that lie in `c_0(X)` form a linear subspace. -/
def RelatedResult.c0_is_subspace_of_linf : Prop :=
  ∀ X : Type u, ∃ S : Submodule ℝ (lp (fun _ : X => ℝ) (⊤ : ENNReal)),
    ∀ f, f ∈ S ↔ IsInC0 f

/-- Halbeisen, Related Result 73. For every infinite type `X`, the subspace `c_0(X)` of `ℓ_∞(X)` is not
complemented: there is no bounded linear map from `ℓ_∞(X)` into itself that fixes `c_0(X)` pointwise and has
range inside `c_0(X)`. -/
def RelatedResult.c0_not_complemented_in_linf : Prop :=
  ∀ X : Type u, Infinite X → ¬ ∃ P : lp (fun _ : X => ℝ) (⊤ : ENNReal) →L[ℝ] lp (fun _ : X => ℝ) (⊤ : ENNReal),
    (∀ f, IsInC0 (P f)) ∧ ∀ f, IsInC0 f → P f = f

end Halbeisen
