/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 3: Hindman's theorem and the Milliken–Taylor theorem

The related result states two claims about finite colourings of the natural numbers and of finite sets
of finite subsets of `ω`. The first, Hindman's theorem, says that for every finite colouring of `ω`
there is an infinite `x ⊆ ω` all of whose nonempty finite sums of distinct elements of `x` have the same
colour. The second, the Milliken–Taylor theorem, is a strengthening of Ramsey's theorem for families of
pairwise unmeshed finite sets: for every `n` and every finite colouring of the `n`-element sets of
pairwise unmeshed finite subsets of `ω` there is an infinite family `H` of pairwise unmeshed finite
subsets whose `n`-element sets `⟨H⟩^n` are monochromatic.

The notions of unmeshed sets, of the relation `I ⊑ H`, of `⟨ω⟩^ω` and of `⟨H⟩^n` are defined here, since
the glossary does not contain them and only this related result uses them. Both claims are stated as
propositions, not proved. Colourings are total functions, as in the glossary's conventions; a
degenerate-case convention is recorded in the flags of the translation: the finite sets involved are
required to be nonempty, since `max` and `min` are needed to make sense of the book's definition of
unmeshed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion, used only by this related result). Two nonempty finite
sets `K₁, K₂ ⊆ ω` are unmeshed when one lies entirely below the other. The book's wording
`max K₁ < min K₂` or `max K₂ < min K₁` is stated here without `max` and `min`; for nonempty sets the
two forms agree. The nonemptiness clauses are the degenerate-case convention of the translation. -/
def Unmeshed (K₁ K₂ : Finset ℕ) : Prop :=
  K₁.Nonempty ∧ K₂.Nonempty ∧
    ((∀ a ∈ K₁, ∀ b ∈ K₂, a < b) ∨ (∀ a ∈ K₁, ∀ b ∈ K₂, b < a))

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). A family `H` of finite subsets of `ω` is pairwise
unmeshed when each of its members is a nonempty finite set and any two distinct members are unmeshed. -/
def PairwiseUnmeshed (H : Set (Finset ℕ)) : Prop :=
  (∀ K ∈ H, K.Nonempty) ∧ ∀ K₁ ∈ H, ∀ K₂ ∈ H, K₁ ≠ K₂ → Unmeshed K₁ K₂

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). `⟨ω⟩^ω`: the set of all infinite families of pairwise
unmeshed finite subsets of `ω`. -/
def unmeshedFamilies : Set (Set (Finset ℕ)) :=
  {H | H.Infinite ∧ PairwiseUnmeshed H}

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). For two families `I` and `H` of pairwise unmeshed finite
subsets of `ω`, `I ⊑ H` holds when every member of `I` is the union of finitely many members of `H`. The
union is over a nonempty finite subfamily, matching the nonemptiness of the finite sets involved. -/
def UnmeshedSubseteq (I H : Set (Finset ℕ)) : Prop :=
  PairwiseUnmeshed I ∧ PairwiseUnmeshed H ∧
    ∀ i ∈ I, ∃ F : Finset (Finset ℕ), F.Nonempty ∧ (F : Set (Finset ℕ)) ⊆ H ∧ i = F.sup id

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). `⟨H⟩^n`: the family of `n`-element sets `I` of finite
subsets of `ω` with `I ⊑ H`. Members are finite sets of finite sets, so they are `Finset`s. -/
def unmeshedNSets (H : Set (Finset ℕ)) (n : ℕ) : Set (Finset (Finset ℕ)) :=
  {I | I.card = n ∧ UnmeshedSubseteq (I : Set (Finset ℕ)) H}

/-- Halbeisen, Related Result 3, Hindman's theorem. For every finite colouring `π` of `ω` there is an
infinite `x ⊆ ω` such that the sums `∑ F` over nonempty finite `F ⊆ x` all receive one colour. -/
def RelatedResult.hindman_theorem : Prop :=
  ∀ (r : ℕ) (π : ℕ → Fin r), ∃ x ∈ infSubsets (univ : Set ℕ), ∃ c : Fin r,
    ∀ s ∈ {s : ℕ | ∃ F ∈ finSets x, F.Nonempty ∧ s = ∑ a ∈ F, a}, π s = c

/-- Halbeisen, Related Result 3, the Milliken–Taylor theorem. For every `n` and every finite colouring `π`
of the `n`-element sets of pairwise unmeshed finite subsets of `ω`, there is an infinite family `H` of
pairwise unmeshed finite subsets of `ω` such that `⟨H⟩^n` is monochromatic. -/
def RelatedResult.milliken_taylor_theorem : Prop :=
  ∀ (n r : ℕ) (π : Finset (Finset ℕ) → Fin r), ∃ H ∈ unmeshedFamilies, ∃ c : Fin r,
    ∀ I ∈ unmeshedNSets H n, π I = c

end Halbeisen
