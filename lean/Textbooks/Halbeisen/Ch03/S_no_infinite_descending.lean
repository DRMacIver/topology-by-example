/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.no_infinite_descending: no infinite descending membership sequence

This item records a consequence of the Axiom of Foundation: there is no sequence of pure sets in which each term
is a member of the previous one, indefinitely. The formalization states the conclusion alone, as a claim about
all sequences `f : ℕ → ZFSet` of pure sets, with the descent written as `f (n + 1) ∈ f n` for every `n`. The
Axiom of Foundation is not a hypothesis of the statement: it is available in the glossary as `ZFAx.Foundation`,
and the proof uses it. The argument passes to the set of the terms of the sequence and applies Foundation to
that set; this is carried out directly. No claim of the item
is deferred.

Reading note: the book's sentence is read as a claim about every sequence of sets, not about a sequence given
in advance. The statement is true in `ZFSet`, since Foundation holds there (`ZFAx.foundation_holds`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.no_infinite_descending. There is no sequence of pure sets whose consecutive terms descend
by membership at every step. -/
theorem no_infinite_descending_sequence :
    ¬ ∃ f : ℕ → ZFSet.{u}, ∀ n : ℕ, f (n + 1) ∈ f n := by
  rintro ⟨f, hf⟩
  -- The set of terms of the sequence is nonempty, so Foundation gives a term `f n` that is disjoint from it.
  obtain ⟨y, hy, hdisj⟩ := ZFAx.foundation_holds (ZFSet.range f) ⟨f 0, ZFSet.mem_range_self 0⟩
  obtain ⟨n, rfl⟩ := ZFSet.mem_range.1 hy
  -- The next term lies in `f n` and in the set of terms, contradicting disjointness.
  have hmem : f (n + 1) ∈ f n ∩ ZFSet.range f :=
    ZFSet.mem_inter.2 ⟨hf n, ZFSet.mem_range_self (f := f) (n + 1)⟩
  rw [hdisj] at hmem
  exact ZFSet.notMem_empty _ hmem

end Halbeisen
