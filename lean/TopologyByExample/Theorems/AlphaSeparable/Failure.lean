/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSeparable.Tips
public import TopologyByExample.Theorems.AlphaFibres.Deletion
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The collapse which leaves just the transversals

Each row of the ground set meets each transversal once. A set
containing almost all of infinitely many rows permits infinitely
many hits at every parameter. Hence no such set can meet every
transversal only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open scoped Function

namespace TopologyByExample.Alpha.Transversal

open PsiPartitions

variable {T : Set Bits} {c : T → ℕ → ℕ}

/-- The disjoint rows of the ground set. -/
def column (n : ℕ) := {p : ℕ | p.unpair.1 = n}

theorem column_infinite (n : ℕ) : (column n).Infinite := by
  have hi : Injective (Nat.pair n) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  apply (infinite_range_of_injective hi).mono
  rintro _ ⟨m, rfl⟩
  exact congrArg Prod.fst (Nat.unpair_pair n m)

theorem column_disjoint : Pairwise (Disjoint on column) :=
  fun _ _ hn ↦ disjoint_left.mpr fun _ h h' ↦ hn (Eq.trans (Eq.symm h) h')

private theorem column_hits (x : T) (n : ℕ) :
    (column n ∩ trace c (.inl x)).Finite := by
  apply (finite_singleton (path c x n)).subset
  rintro _ ⟨hp, m, rfl⟩
  have he : m = n := (first x m (c x m)).symm.trans hp
  exact congrArg _ he

private theorem all_eligible (x : T) {S : Set ℕ}
    (h : {n | (column n \ S).Finite}.Infinite) : (eligible x S).Infinite := by
  apply h.mono
  intro n hn
  by_contra he
  apply infinite_range_of_injective (node_injective x n)
  apply (show (column n \ S).Finite from hn).subset
  rintro _ ⟨m, rfl⟩
  exact ⟨first _ _ _, fun hp ↦ he ⟨m, hp⟩⟩

/-- Keeping just the transversal traces destroys α₁.₅. -/
theorem failure [Uncountable T] (hc : Simultaneous node c) :
    ¬Space .half (OnePoint (PsiSpace ((system c).trace '' range Sum.inl))) := by
  let A := (system c).trace '' range Sum.inl
  have ht := (system c).image_almostDisjoint (range Sum.inl)
  have ha (n) : Orthogonal.Avoids A (column n) := by
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact column_hits x n
  intro h
  obtain ⟨S, -, -, -, hs, hm⟩ :=
    (Psi.space_iff_selects ht (Orthogonal.converges_iff A)).mp h column
      (fun n ↦ ⟨to_countable _, column_infinite n, (Orthogonal.converges_iff A _).mpr (ha n)⟩)
      (fun _ ↦ column_disjoint)
  have hf := (Orthogonal.converges_iff A _).mp hs
  apply not_countable_univ (α := T)
  have hC : (missed c S).Countable := hc S
  apply hC.mono
  intro x _
  exact ⟨all_eligible x hm, finite_hits x S (c := c)
    (hf _ (mem_image_of_mem (system c).trace (mem_range_self x)))⟩

theorem bad_image [Uncountable T] (hc : Simultaneous node c) :
    ¬AllProperImages .half (system c).compactum :=
  fun h ↦ failure hc ((system c).allProper_iff_subfamily.mp h _ (image_subset_range _ _))

end TopologyByExample.Alpha.Transversal
