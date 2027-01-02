/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sparse.Basic
public import TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009

/-!
# One hit per late block

The indices in block `n` are `pair n k` for `k ≤ n`. A finite family
meeting at most one set per generator per late block cannot cover
a transversal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

open Filter
open Cardinal hiding univ
open CardinalCharacteristics

/-- At most one row met in each sufficiently late block. -/
def Few (t : ℕ → Set D) (A : Set D) : Prop :=
  ∀ᶠ n in atTop, ∀ k ≤ n, ∀ l ≤ n,
    (t (Nat.pair n k) ∩ A).Nonempty → (t (Nat.pair n l) ∩ A).Nonempty → k = l

/-- The union of the rows in block `n`. -/
def block (t : ℕ → Set D) (n : ℕ) : Set D := ⋃ k ∈ Iic n, t (Nat.pair n k)

variable {t : ℕ → Set D} {A : Set D}

/-- A set eventually avoiding the rows satisfies the block restriction. -/
theorem few_of_disjoint (hd : ∀ᶠ n in atTop, Disjoint (t n) A) : Few t A := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hd
  filter_upwards [eventually_ge_atTop N] with n hn
  rintro k _ _ _ ⟨x, hx, ha⟩ _
  exact (disjoint_left.mp (hN _ (hn.trans (Nat.left_le_pair n k))) hx ha).elim

/-- No finite union of such sets meets every row. -/
theorem misses_row {C : Set (Set D)} (hc : C.Finite) (h : ∀ A ∈ C, Few t A) :
    ∃ n, Disjoint (t n) (⋃₀ C) := by
  classical
  have : Finite C := hc.to_subtype
  obtain ⟨n, hn, he⟩ := ((eventually_ge_atTop (Nat.card C)).and
    (hc.eventually_all.mpr h)).exists
  by_contra! bad
  have ex (k : Fin (n + 1)) : ∃ A : C, (t (Nat.pair n k) ∩ A.val).Nonempty := by
    obtain ⟨z, hz, hs⟩ := not_disjoint_iff.mp (bad (Nat.pair n k))
    obtain ⟨B, hb, hB⟩ := mem_sUnion.mp hs
    exact ⟨⟨B, hb⟩, z, hz, hB⟩
  choose a ha using ex
  have hi : Injective a := by
    intro k l hkl
    exact Fin.ext (he _ (a l).property k (Nat.le_of_lt_succ k.isLt)
      l (Nat.le_of_lt_succ l.isLt) (hkl ▸ ha k) (ha l))
  have hcard := Nat.card_le_card_of_injective a hi
  rw [Nat.card_fin] at hcard
  exact hn.not_gt hcard

/-- Passing to blocks retains disjointness. -/
theorem disjoint_blocks (hd : Pairwise (Disjoint on t)) :
    Pairwise (Disjoint on block t) := by
  intro n m hnm
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp hx
  obtain ⟨l, _, hl⟩ := mem_iUnion₂.mp hy
  exact disjoint_left.mp (hd (show Nat.pair n k ≠ Nat.pair m l from
    fun he ↦ hnm (Nat.pair_eq_pair.mp he).1)) hk hl

/-- If a new generator has at most one point in each late block,
it meets at most one row there. -/
theorem few_of_subsingleton (hd : Pairwise (Disjoint on t))
    (h : ∀ᶠ n in atTop, (block t n ∩ A).Subsingleton) : Few t A := by
  filter_upwards [h] with n hn
  rintro k hk l hl ⟨x, hx, ha⟩ ⟨y, hy, hb⟩
  have he : x = y := hn ⟨mem_iUnion₂.mpr ⟨k, hk, hx⟩, ha⟩
    ⟨mem_iUnion₂.mpr ⟨l, hl, hy⟩, hb⟩
  exact (Nat.pair_eq_pair.mp (show Nat.pair n k = Nat.pair n l from
    of_not_not fun hne ↦ disjoint_left.mp (hd hne) hx (he.symm ▸ hy))).2

end TopologyByExample.Alpha.Transversal.Sparse
