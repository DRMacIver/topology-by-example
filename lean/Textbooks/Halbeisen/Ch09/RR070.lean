/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen, Related Result 70: eventually different families and their relatives

This file records the claims of the Related Result about eventually different families, eventually different
families of permutations and cofinitary groups, and the three cardinal characteristics that are the least sizes
of their maximal members. The chapter glossary has none of these notions, so they are defined here in local
definitions. The meagre ideal is taken on the Baire space `ℕ → ℕ`, with the product topology on the discrete
`ℕ`, which is the space of the book's own meagre ideal in Chapter 22: a meagre set is Chapter 22's glossary
notion `IsBaireMeagre` (imported). The uniformity number of that ideal is the local `nonMeagreNumber`, since no
glossary defines it. The book's general definition of the uniformity number (Related Result 161) is phrased
for ideals on the reals; the reading on `ℕ → ℕ` is kept here, and gives the same cardinal by the standard
correspondence between the meagre ideals of the two spaces. Three inequalities `non(𝓜) ≤ 𝔞ₑ, 𝔞ₚ, 𝔞_g` are stated, each as a Related Result claim,
together with the observation that a non-identity element of a cofinitary group has only finitely many fixed
points. The Related Result's claims about random and template models, its open problems and its pointer to the
literature on cofinitary groups are not stated here.

The minimal sizes are defined as infima of sets of cardinals. Each such set is nonempty in ZFC: a maximal family
of each kind exists by Zorn's lemma, and the whole Baire space is not meagre by the Baire category theorem. So
each infimum is the least member of its set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- An eventually different family of functions `ℕ → ℕ`: any two distinct members agree in only finitely
many places. -/
def IsEventuallyDifferent (F : Set (ℕ → ℕ)) : Prop :=
  ∀ f ∈ F, ∀ g ∈ F, f ≠ g → {n : ℕ | f n = g n}.Finite

-- LOCAL DEF
/-- An eventually different family of permutations of `ℕ`: a set of permutations any two distinct members of
which agree in only finitely many places. -/
def IsEventuallyDifferentPermFamily (F : Set (Equiv.Perm ℕ)) : Prop :=
  ∀ σ ∈ F, ∀ τ ∈ F, σ ≠ τ → {n : ℕ | σ n = τ n}.Finite

-- LOCAL DEF
/-- A cofinitary group: an eventually different family of permutations that contains the identity and is closed
under composition and under inverses. -/
def IsCofinitaryGroup (G : Set (Equiv.Perm ℕ)) : Prop :=
  IsEventuallyDifferentPermFamily G ∧ (1 : Equiv.Perm ℕ) ∈ G ∧
    (∀ σ ∈ G, ∀ τ ∈ G, σ * τ ∈ G) ∧ (∀ σ ∈ G, σ⁻¹ ∈ G)

-- LOCAL DEF
/-- A maximal eventually different family of functions: an eventually different family that no strictly larger
eventually different family contains. -/
def IsMaximalEventuallyDifferent (F : Set (ℕ → ℕ)) : Prop :=
  IsEventuallyDifferent F ∧ ∀ G : Set (ℕ → ℕ), IsEventuallyDifferent G → F ⊆ G → G = F

-- LOCAL DEF
/-- A maximal eventually different family of permutations: an eventually different family of permutations that
no strictly larger one contains. -/
def IsMaximalEventuallyDifferentPerm (F : Set (Equiv.Perm ℕ)) : Prop :=
  IsEventuallyDifferentPermFamily F ∧
    ∀ G : Set (Equiv.Perm ℕ), IsEventuallyDifferentPermFamily G → F ⊆ G → G = F

-- LOCAL DEF
/-- A maximal cofinitary group: a cofinitary group that no strictly larger cofinitary group contains. -/
def IsMaximalCofinitaryGroup (G : Set (Equiv.Perm ℕ)) : Prop :=
  IsCofinitaryGroup G ∧ ∀ H : Set (Equiv.Perm ℕ), IsCofinitaryGroup H → G ⊆ H → H = G

-- LOCAL DEF
/-- The uniformity number `non(𝓜)` of the meagre ideal on the Baire space: the least cardinality of a subset
that is not meagre (`IsBaireMeagre`, Chapter 22's glossary). This is the reading on `ℕ → ℕ`; the reading on
the reals is a different statement in Lean, with the same value by a standard fact. No glossary defines
`non(𝓜)`, so it stays local. -/
noncomputable def nonMeagreNumber : Cardinal.{0} :=
  sInf {κ | ∃ X : Set (ℕ → ℕ), ¬ IsBaireMeagre X ∧ #X = κ}

-- LOCAL DEF
/-- The number `𝔞ₑ`: the least cardinality of a maximal eventually different family of functions. -/
noncomputable def eventuallyDifferentNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (ℕ → ℕ), IsMaximalEventuallyDifferent F ∧ #F = κ}

-- LOCAL DEF
/-- The number `𝔞ₚ`: the least cardinality of a maximal eventually different family of permutations. -/
noncomputable def eventuallyDifferentPermNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Equiv.Perm ℕ), IsMaximalEventuallyDifferentPerm F ∧ #F = κ}

-- LOCAL DEF
/-- The number `𝔞_g`: the least cardinality of a maximal cofinitary group. -/
noncomputable def cofinitaryGroupNumber : Cardinal.{0} :=
  sInf {κ | ∃ G : Set (Equiv.Perm ℕ), IsMaximalCofinitaryGroup G ∧ #G = κ}

/-- Halbeisen, Related Result 70. The uniformity number of the meagre ideal is at most the least size of a
maximal eventually different family of functions. -/
def RelatedResult.non_meagre_le_eventuallyDifferentNumber : Prop :=
  nonMeagreNumber ≤ eventuallyDifferentNumber

/-- Halbeisen, Related Result 70. The uniformity number of the meagre ideal is at most the least size of a
maximal eventually different family of permutations. -/
def RelatedResult.non_meagre_le_eventuallyDifferentPermNumber : Prop :=
  nonMeagreNumber ≤ eventuallyDifferentPermNumber

/-- Halbeisen, Related Result 70. The uniformity number of the meagre ideal is at most the least size of a
maximal cofinitary group. -/
def RelatedResult.non_meagre_le_cofinitaryGroupNumber : Prop :=
  nonMeagreNumber ≤ cofinitaryGroupNumber

/-- Halbeisen, Related Result 70. In a cofinitary group, every element other than the identity fixes only finitely
many points. This follows from the definition, since such an element and the identity are distinct members of
the family and so agree in only finitely many places. -/
def RelatedResult.cofinitary_nonidentity_finitely_many_fixed_points : Prop :=
  ∀ G : Set (Equiv.Perm ℕ), IsCofinitaryGroup G → ∀ g ∈ G, g ≠ 1 → {n : ℕ | g n = n}.Finite

end Halbeisen
