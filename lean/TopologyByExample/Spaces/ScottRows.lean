/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondLadders

/-!
# Diamond rows of separated countable sets

A row guesses whole countable supports rather than single ordinals.
Empty rows still occur at closure points of arbitrary functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.ScottLadder

open OrdinalCombinatorics

/-- The countable ordinals. -/
abbrev I := OmegaOne

/-- The least countable ordinal provides the starting point of the ladder construction. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- Blocks separated from one another and escaping every earlier ordinal. -/
structure Row (a : I) where
  /-- The successive blocks. -/
  block : ℕ → Set I
  /-- Blocks are nonempty. -/
  inhabited : ∀ n, (block n).Nonempty
  /-- All points precede the row index. -/
  below : ∀ n, block n ⊆ Iio a
  /-- Each block precedes every later block. -/
  sep : ∀ m n, m < n → ∀ x ∈ block m, ∀ y ∈ block n, x < y
  /-- A final segment lies above each earlier ordinal. -/
  high : ∀ b < a, ∃ n, ∀ k ≥ n, block k ⊆ Ioi b

/-- A system of guessing rows with empty rows at closure points. -/
structure System where
  /-- The active row indices. -/
  active : Set I
  /-- The rows. -/
  row : ∀ a : active, Row a.val
  /-- Guess an unbounded family. -/
  guess : ∀ T : Set (Set I), (∀ b : I, ∃ s ∈ T,
    s.Countable ∧ s.Nonempty ∧ s ⊆ Ioi b) → ∃ a, ∀ n, (row a).block n ∈ T
  /-- The omitted indices include a limit closure point of every function. -/
  quiet : ∀ f : I → I, ∃ a, IsSuccLimit a ∧ a ∉ active ∧ ∀ b < a, f b < a

private def Rich (d : DiamondSequence) (a : I) : Prop :=
  IsSuccLimit a ∧ ∀ b < a, ∃ i ∈ d.guess a, (d.delayed i).Nonempty ∧
    d.delayed i ⊆ Ioi b ∧ ∃ c < a, d.delayed i ⊆ Iio c

private theorem choose_row (d : DiamondSequence) (a : I) (ha : Rich d a) :
    ∃ R : Row a, ∀ n, ∃ i ∈ d.guess a, d.delayed i = R.block n := by
  obtain ⟨L⟩ := exists_ladder ⟨a, ha.1⟩
  have aux (b : Iio a) : ∃ i : I, ∃ c : Iio a, i ∈ d.guess a ∧
      (d.delayed i).Nonempty ∧ d.delayed i ⊆ Ioi b.val ∧ d.delayed i ⊆ Iio c.val := by
    obtain ⟨i, hi, hn, hg, c, hc, hs⟩ := ha.2 _ b.property
    exact ⟨i, ⟨c, hc⟩, hi, hn, hg, hs⟩
  choose i c hi hn hg hs using aux
  let l (n : ℕ) : Iio a := ⟨L.point n, L.below n⟩
  let b : ℕ → Iio a := Nat.rec (l 0) fun n p ↦ max (l (n+1)) (c p)
  have hstep (n : ℕ) : c (b n) ≤ b (n+1) := le_max_right _ _
  have hbig (n : ℕ) : l n ≤ b n := by
    cases n with
    | zero => exact le_rfl
    | succ n => exact le_max_left _ _
  have hm : Monotone b := by
    apply monotone_nat_of_le_succ
    intro n
    obtain ⟨x, hx⟩ := hn (b n)
    exact le_trans (show b n ≤ c (b n) from
      ((show (b n).val < x from hg _ hx).trans (hs _ hx)).le) (hstep n)
  refine ⟨⟨fun n ↦ d.delayed (i (b n)), fun n ↦ hn _, fun n ↦
    (hs _).trans (Iio_subset_Iio (c (b n)).property.le), ?_, ?_⟩,
    fun n ↦ ⟨_, hi _, rfl⟩⟩
  · intro m n hmn x hx y hy
    exact lt_trans (lt_of_lt_of_le (show x < (c (b m)).val from hs _ hx)
      (show (c (b m)).val ≤ (b n).val from (hstep m).trans (hm hmn))) (hg _ hy)
  intro t ht
  obtain ⟨n, hnt⟩ := L.cofinal t ht
  refine ⟨n, fun k hk y hy ↦ ?_⟩
  exact (hnt.trans_le (show (l n).val ≤ (b k).val from (hbig n).trans (hm hk))).trans (hg _ hy)

private theorem closure_guess (d : DiamondSequence) (A : Set I) (f : I → I) :
    ∃ a : I, IsSuccLimit a ∧ (∀ b < a, f b < a) ∧ d.guess a = A ∩ Iio a := by
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [I, OmegaOne, RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : I | ∀ b < a, f b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (f b))
  obtain ⟨a, h, hl, hf⟩ := d.stationary A (isClub_limitStages.inter hcf hc)
  exact ⟨a, hl, hf, h⟩

/-- Diamond guesses blocks at a limit closure point of their code and height bounds. -/
theorem exists_system (h : Diamond) : Nonempty System := by
  obtain ⟨d⟩ := h
  let A : Set I := {a | Rich d a}
  choose R hr using fun a : A ↦ choose_row d a.val a.property
  refine ⟨⟨A, R, ?_, ?_⟩⟩
  · intro T ht
    choose S hT hc hn hb using ht
    choose i hi using fun b ↦ d.exists_delayed (hc b)
    choose c hs using fun b ↦ exists_bound_of_countable (hc b)
    obtain ⟨a, hl, hf, hg⟩ := closure_guess d (range i) (fun b ↦ max (c b) (i b))
    have ha : a ∈ A := by
      refine ⟨hl, fun b hba ↦ ?_⟩
      obtain ⟨hca, hia⟩ := max_lt_iff.mp (hf b hba)
      refine ⟨i b, hg.symm ▸ ⟨mem_range_self _, hia⟩, ?_⟩
      rw [hi]
      exact ⟨hn b, hb b, c b, hca, hs b⟩
    refine ⟨⟨a, ha⟩, fun n ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := hr ⟨a, ha⟩ n
    obtain ⟨b, rfl⟩ := (show j ∈ range i ∩ Iio a from hg ▸ hj).1
    rw [← he, hi]
    exact hT _
  intro f
  obtain ⟨a, hl, hf, hg⟩ := closure_guess d ∅ f
  refine ⟨a, hl, fun ha ↦ ?_, hf⟩
  obtain ⟨i, hi, _⟩ := ha.2 ⊥ hl.bot_lt
  exact (show i ∈ (∅ : Set I) ∩ Iio a from hg ▸ hi).1

end TopologyByExample.ScottLadder
