/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch29

/-!
# Halbeisen 29.S.k_lusin_unbounded: K-Lusin sets are the strongly unbounded sets

The remark says that the K-Lusin sets are exactly the uncountable subsets of the Baire space all of whose
uncountable subsets are unbounded, and that this is why they are called strongly unbounded. The Lean file
introduces the name `IsStronglyUnbounded` (a local definition, flagged) for that condition, using the
Chapter 9 notion `IsUnboundedFamily` of an unbounded family, and states one equivalence with the glossary
predicate `IsKLusinSet`. Both sides are predicates on subsets of `ℕ → ℕ`, and the equivalence holds for
every `X`, so no hypothesis is needed.

The closing comment of the remark, on the use of these sets in later forcing arguments, is motivation with
no definite claim. It is not formalized here (class
NO_FORMAL_CONTENT). The remark needs no Cited or Related Result proposition: the book omits its proof as obvious. The proof given
here is direct. An uncountable subset of a K-Lusin set that is bounded by some `f` is covered by countably many
compact sets of the form `{g | ∀ n, g n ≤ b n}`, and a compact set is pointwise bounded, so the other
direction follows by applying unboundedness to `f + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 29.S.k_lusin_unbounded (the name "strongly unbounded" that the remark introduces). A set
`X ⊆ ω^ω` is strongly unbounded when it is uncountable and every uncountable subset of `X` is an unbounded
family in the sense of Chapter 9. new. -/
def IsStronglyUnbounded (X : Set (ℕ → ℕ)) : Prop :=
  ¬ X.Countable ∧ ∀ Y ⊆ X, ¬ Y.Countable → IsUnboundedFamily Y

/-- Halbeisen 29.S.k_lusin_unbounded. A set `X ⊆ ω^ω` is a K-Lusin set exactly when it is strongly unbounded,
that is, when it is uncountable and each of its uncountable subsets is unbounded. -/
private lemma isBaireCompact_le_bound (f : ℕ → ℕ) : IsBaireCompact {g : ℕ → ℕ | ∀ n, g n ≤ f n} := by
  apply isBaireCompact_of_isCompact
  have h : {g : ℕ → ℕ | ∀ n, g n ≤ f n} = Set.pi Set.univ (fun n => Set.Iic (f n)) := by
    ext g
    exact ⟨fun hg n _ => hg n, fun hg n => hg n (Set.mem_univ n)⟩
  rw [h]
  exact isCompact_univ_pi fun n => (Set.finite_Iic (f n)).isCompact

theorem isKLusinSet_iff_isStronglyUnbounded (X : Set (ℕ → ℕ)) :
    IsKLusinSet X ↔ IsStronglyUnbounded X := by
  unfold IsKLusinSet IsStronglyUnbounded
  constructor
  · rintro ⟨hnc, hK⟩
    refine ⟨hnc, fun Y hYX hYnc => ?_⟩
    unfold IsUnboundedFamily
    intro f
    by_contra hcon
    have hcon' : ∀ g ∈ Y, EventuallyLT g f := fun g hg => by
      by_contra h
      exact hcon ⟨g, hg, h⟩
    apply hYnc
    have hcount : (⋃ p : ℕ × ℕ,
        X ∩ {g : ℕ → ℕ | ∀ n, g n ≤ (fun n => if n < p.1 then p.2 else f n) n}).Countable :=
      Set.countable_iUnion fun p => hK _ (isBaireCompact_le_bound _)
    refine hcount.mono ?_
    intro g hg
    obtain ⟨N, hN⟩ := hcon' g hg
    refine Set.mem_iUnion.2 ⟨(N, (Finset.range N).sup g), hYX hg, ?_⟩
    intro n
    show g n ≤ (if n < N then (Finset.range N).sup g else f n)
    split_ifs with hn
    · exact Finset.le_sup (f := g) (Finset.mem_range.2 hn)
    · exact (hN n (by omega)).le
  · rintro ⟨hnc, hU⟩
    refine ⟨hnc, fun K hK => ?_⟩
    by_contra hKc
    have hKm : IsCompact K := isCompact_of_isBaireCompact hK
    have hbd : ∀ n, ∃ b : ℕ, ∀ g ∈ K, g n ≤ b := by
      intro n
      obtain ⟨b, hb⟩ := (hKm.image (continuous_apply n)).bddAbove
      exact ⟨b, fun g hg => hb ⟨g, hg, rfl⟩⟩
    choose f hf using hbd
    have hUn := hU (X ∩ K) Set.inter_subset_left hKc
    unfold IsUnboundedFamily at hUn
    obtain ⟨g, ⟨-, hgK⟩, hnot⟩ := hUn (fun n => f n + 1)
    apply hnot
    refine ⟨0, fun n _ => ?_⟩
    show g n < f n + 1
    have := hf n g hgK
    omega

end Halbeisen
