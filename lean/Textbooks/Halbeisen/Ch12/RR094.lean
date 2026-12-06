/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen, Related Result 94: non-repetitive sequences and sums of blocks

This file renders the claims of Related Result 94 in Lean. A segment is a block of consecutive terms of a
sequence, and two adjacent segments abut without overlapping. A sequence is non-repetitive when no two adjacent
segments are equal, and strongly non-repetitive when no two adjacent segments of the same length are permutations
of each other. Segments, these two notions and the finite version for words are not in the glossary, so they are
defined here; the glossary has no sequence notion beyond finite lists. The claims stated are: the existence of
infinite non-repetitive sequences on three symbols; the bound of three on the length of a non-repetitive word on
two symbols (the finite word is read with its own segments, so the bound concerns finite words); the existence of
strongly non-repetitive sequences on four symbols; the prime-replacement construction and, from it, the existence of an infinite integer sequence of finite range
with no two adjacent segments of equal product; the negative answer for equal sums; and the statement that every
such sequence has arbitrarily long runs of adjacent segments with a common sum. The two open questions of the
Related Result are not stated. The results are cited in the book and are not proved here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 94 (local notion). The segment of length `k` starting at position `i` of a
sequence `s`: the list of the `k` consecutive terms `s i, s (i + 1), …, s (i + k - 1)`. -/
def seqSegment {α : Type u} (s : ℕ → α) (i k : ℕ) : List α :=
  List.ofFn fun j : Fin k => s (i + (j : ℕ))

-- LOCAL DEF
/-- Halbeisen, Related Result 94 (local notion). A sequence is non-repetitive when no two adjacent segments are
identical; adjacent segments of length `k` start at `i` and at `i + k`. Identical segments have equal lengths, so
the same length is used throughout. -/
def IsNonRepetitiveSeq {α : Type u} (s : ℕ → α) : Prop :=
  ∀ i k : ℕ, 0 < k → seqSegment s i k ≠ seqSegment s (i + k) k

-- LOCAL DEF
/-- Halbeisen, Related Result 94 (local notion). A sequence is strongly non-repetitive when no two adjacent
segments of the same length are permutations of each other. -/
def IsStronglyNonRepetitiveSeq {α : Type u} (s : ℕ → α) : Prop :=
  ∀ i k : ℕ, 0 < k → ¬ (seqSegment s i k).Perm (seqSegment s (i + k) k)

-- LOCAL DEF
/-- Halbeisen, Related Result 94 (local notion). The finite version of non-repetitiveness for a word `w`: no two
adjacent segments of length `k` lying inside `w` are identical. -/
def IsNonRepetitiveWord {α : Type u} (w : List α) : Prop :=
  ∀ i k : ℕ, 0 < k → i + 2 * k ≤ w.length → (w.drop i).take k ≠ (w.drop (i + k)).take k

/-- Halbeisen, Related Result 94. There is an infinite non-repetitive sequence on three symbols. The book
attributes this to Pleasants and gives no proof. -/
def RelatedResult.exists_nonRepetitive_three_symbols : Prop :=
  ∃ s : ℕ → Fin 3, IsNonRepetitiveSeq s

/-- Halbeisen, Related Result 94. Every non-repetitive word on two symbols has length at most three. The book
calls this obvious. -/
def RelatedResult.nonRepetitive_two_symbols_length_le_three : Prop :=
  ∀ w : List (Fin 2), IsNonRepetitiveWord w → w.length ≤ 3

/-- Halbeisen, Related Result 94. There is an infinite strongly non-repetitive sequence on four symbols. The
book attributes this to Keränen. -/
def RelatedResult.exists_stronglyNonRepetitive_four_symbols : Prop :=
  ∃ s : ℕ → Fin 4, IsStronglyNonRepetitiveSeq s

/-- Halbeisen, Related Result 94. The book's construction: if a strongly non-repetitive sequence on a finite set
of symbols has its symbols replaced by pairwise distinct primes, the resulting integer sequence has finite range
and no two adjacent segments (of any lengths) with the same product. -/
def RelatedResult.prime_replacement_adjacent_segments_distinct_products : Prop :=
  ∀ (α : Type u) [Finite α] (s : ℕ → α), IsStronglyNonRepetitiveSeq s →
    ∀ p : α → ℕ, Function.Injective p → (∀ a, (p a).Prime) →
      (Set.range fun n => (p (s n) : ℤ)).Finite ∧
        ∀ i k m : ℕ, 0 < k → 0 < m →
          (seqSegment (fun n => (p (s n) : ℤ)) i k).prod ≠
            (seqSegment (fun n => (p (s n) : ℤ)) (i + k) m).prod

/-- Halbeisen, Related Result 94. Some infinite integer sequence with finite range has pairwise distinct
products on every pair of neighbouring blocks of terms (the existential consequence of the construction above,
applied to a strongly non-repetitive sequence on four symbols). -/
def RelatedResult.exists_adjacent_segments_distinct_products : Prop :=
  ∃ s : ℕ → ℤ, (Set.range s).Finite ∧
    ∀ i k m : ℕ, 0 < k → 0 < m → (seqSegment s i k).prod ≠ (seqSegment s (i + k) m).prod

/-- Halbeisen, Related Result 94. Every infinite integer sequence with finite range has two neighbouring blocks
of terms whose sums agree. This is the negative answer to the sum question. -/
def RelatedResult.no_sequence_adjacent_segments_distinct_sums : Prop :=
  ¬ ∃ s : ℕ → ℤ, (Set.range s).Finite ∧
    ∀ i k m : ℕ, 0 < k → 0 < m → (seqSegment s i k).sum ≠ (seqSegment s (i + k) m).sum

/-- Halbeisen, Related Result 94. For every infinite sequence of integers with finite range and every `N`, there
are `N` adjacent segments, given by strictly increasing cut points `a 0 < a 1 < ⋯ < a N`, whose sums are all equal
to a common value `c`. The book attributes this to Hungerbühler and Halbeisen. -/
def RelatedResult.arbitrarily_many_adjacent_segments_equal_sums : Prop :=
  ∀ s : ℕ → ℤ, (Set.range s).Finite → ∀ N : ℕ, ∃ a : Fin (N + 1) → ℕ, StrictMono a ∧
    ∃ c : ℤ, ∀ j : Fin N, ∑ t ∈ Finset.Ico (a j.castSucc) (a j.succ), s t = c

end Halbeisen
