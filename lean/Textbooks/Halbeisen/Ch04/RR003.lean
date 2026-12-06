/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 3: Hindman's theorem and the Milliken–Taylor theorem

Two claims are recorded. Hindman's theorem: colour `ω` with finitely many colours; then some infinite
`x ⊆ ω` is such that adding up the elements of any nonempty finite subset of `x` always lands in one
colour class. The Milliken–Taylor theorem extends Ramsey's theorem from numbers to blocks, that is,
nonempty finite subsets of `ω` any two of which lie one wholly before the other ("unmeshed"). Fix `n` and
give each `n`-element family of pairwise unmeshed blocks one of finitely many colours; then some infinite
pairwise unmeshed family `H` has all of `⟨H⟩^n` in a single colour, where `⟨H⟩^n` consists of the
`n`-element families whose members are unions of members of `H`.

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
subsets of `ω`, `I ⊑ H` says that each member of `I` can be obtained by joining together finitely many members of `H`
(a nonempty finite subfamily, in line with the nonemptiness of the blocks). -/
def UnmeshedSubseteq (I H : Set (Finset ℕ)) : Prop :=
  PairwiseUnmeshed I ∧ PairwiseUnmeshed H ∧
    ∀ i ∈ I, ∃ F : Finset (Finset ℕ), F.Nonempty ∧ (F : Set (Finset ℕ)) ⊆ H ∧ i = F.sup id

-- LOCAL DEF
/-- Halbeisen, Related Result 3 (local notion). `⟨H⟩^n`: the family of `n`-element sets `I` of finite
subsets of `ω` with `I ⊑ H`. Members are finite sets of finite sets, so they are `Finset`s. -/
def unmeshedNSets (H : Set (Finset ℕ)) (n : ℕ) : Set (Finset (Finset ℕ)) :=
  {I | I.card = n ∧ UnmeshedSubseteq (I : Set (Finset ℕ)) H}

/-- Halbeisen, Related Result 3, Hindman's theorem. Given a colouring `π` of `ω` with finitely many
colours, some infinite `x ⊆ ω` has `π (∑ F)` the same for every nonempty finite `F ⊆ x`. -/
def RelatedResult.hindman_theorem : Prop :=
  ∀ (r : ℕ) (π : ℕ → Fin r), ∃ x ∈ infSubsets (univ : Set ℕ), ∃ c : Fin r,
    ∀ s ∈ {s : ℕ | ∃ F ∈ finSets x, F.Nonempty ∧ s = ∑ a ∈ F, a}, π s = c

/-- Halbeisen, Related Result 3, the Milliken–Taylor theorem. Let `n` be given and let `π` colour the
finite families of finite subsets of `ω` with finitely many colours. Then some `H ∈ ⟨ω⟩^ω` (an infinite,
pairwise unmeshed family of blocks) is such that `π` is constant on `⟨H⟩^n`. -/
def RelatedResult.milliken_taylor_theorem : Prop :=
  ∀ (n r : ℕ) (π : Finset (Finset ℕ) → Fin r), ∃ H ∈ unmeshedFamilies, ∃ c : Fin r,
    ∀ I ∈ unmeshedNSets H n, π I = c

end Halbeisen
