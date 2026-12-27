/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Columns
public import Mathlib.Combinatorics.Colex

/-!
# Binary multiplicities

A multiset is equivalent to the finite set of pairs recording the
nonzero bits in all its multiplicities. No finiteness of the index
type is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open Finset

variable {I : Type*}

/-- Interpret an index at bit r as multiplicity two to the r. -/
def decode (s : Finset (ℕ × I)) : Multiset I :=
  ∑ z ∈ s, Multiset.replicate (2 ^ z.1) z.2

theorem count_decode [DecidableEq I] (s : Finset (ℕ × I)) (i : I) :
    (decode s).count i = ∑ r ∈ column s i, 2 ^ r := by
  have h := sum_column s i (fun z ↦ (2 : ℕ) ^ z.1)
  rw [decode, Multiset.count_sum']
  simp only [Multiset.count_replicate, ← sum_filter]
  exact h.symm

/-- Record the nonzero bits of all multiplicities. -/
def encode (s : Multiset I) : Finset (ℕ × I) := by
  classical
  exact s.toFinset.biUnion fun i ↦
    (s.count i).bitIndices.toFinset.image (fun r ↦ (r, i))

open scoped Classical in
theorem column_encode (s : Multiset I) (i : I) :
    column (encode s) i = (s.count i).bitIndices.toFinset := by
  ext r
  rw [mem_column]
  unfold encode
  simp only [mem_biUnion, Multiset.mem_toFinset, mem_image, Prod.mk.injEq]
  constructor
  · rintro ⟨j, -, p, hp, rfl, rfl⟩
    exact hp
  · intro hr
    refine ⟨i, ?_, r, hr, rfl, rfl⟩
    by_contra hn
    rw [Multiset.count_eq_zero_of_notMem hn] at hr
    simp at hr

theorem decode_encode (s : Multiset I) : decode (encode s) = s := by
  classical
  apply Multiset.ext.mpr
  intro i
  rw [count_decode, column_encode, Finset.sum_toFinset_bitIndices_two_pow]

theorem encode_decode (s : Finset (ℕ × I)) : encode (decode s) = s := by
  classical
  ext ⟨r, i⟩
  rw [← mem_column, column_encode, count_decode, Finset.toFinset_bitIndices_sum_two_pow, mem_column]

/-- Equivalence implementing binary expansion of monomials. -/
def binary (I : Type*) : Finset (ℕ × I) ≃ Multiset I :=
  ⟨decode, encode, encode_decode, decode_encode⟩

end TopologyByExample.CellLike
