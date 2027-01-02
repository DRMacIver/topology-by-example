/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.AllRowsExample.Bound
public import TopologyByExample.Theorems.Transversal.Third.Supports
import Mathlib.Data.Nat.Find
import all TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaTriple.Bound
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Approximating a sequence by a set with sublinear sections

Use as long an initial segment of the sequence in each column as its
section sizes permit. The resulting set has sublinear sections and
leaves each row with a projection outside the ultrafilter. If the
recurring infinite sections are also confined to a small projection,
the P-point support lemma controls infinitely many of the remainders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.Transversal.AllRowsExample

open TopologyByExample.Alpha.Matrix SetTheory Triple Third

variable {q : Ultrafilter ℕ} {s : ℕ → Set D}

private theorem prefix_small (h : ∀ i, Small q (s i)) (d : ℕ) : Small q (⋃ i < d, s i) := by
  induction d with
  | zero => exact (h 0).mono (iUnion₂_subset fun i hi ↦ (Nat.not_lt_zero i hi).elim)
  | succ d ih =>
    apply (ih.union (h d)).mono
    apply iUnion₂_subset
    intro i hi
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h' | rfl
    · exact fun _ hz ↦ .inl (mem_iUnion₂.mpr ⟨i, h', hz⟩)
    exact subset_union_right

/-- One small set contains each row apart from a set of columns
outside the ultrafilter, possibly different for each row. -/
theorem diagonal (hq : IsFreeUltrafilter q) (h : ∀ i, Small q (s i)) :
    ∃ G, Small q G ∧ ∀ i, used (s i \ G) ∉ q := by
  classical
  let T (d : ℕ) := ⋃ i < d, s i
  let fits (n d : ℕ) := (row n ∩ T d).Finite ∧ d * (row n ∩ T d).ncard ≤ n
  let g (n : ℕ) := Nat.findGreatest (fits n) n
  have good (n : ℕ) : fits n (g n) := by
    apply Nat.findGreatest_spec (P := fits n) (Nat.zero_le n)
    have he : T 0 = ∅ := subset_empty_iff.mp
      (iUnion₂_subset fun i hi ↦ (Nat.not_lt_zero i hi).elim)
    simp only [fits, he, inter_empty, finite_empty, zero_mul, Nat.zero_le, and_self]
  have grows (d : ℕ) : {n | d ≤ g n} ∈ q := by
    apply mem_of_superset (inter_mem (tail_mem hq d) (prefix_small h d d))
    exact fun n hn ↦ Nat.le_findGreatest (P := fits n) hn.1 hn.2
  let G := {z : D | z ∈ T (g z.1)}
  refine ⟨G, fun k ↦ mem_of_superset (grows k) ?_, fun i he ↦ ?_⟩
  · intro n hn
    have hs : row n ∩ G ⊆ row n ∩ T (g n) := by
      rintro z ⟨hz, ha⟩
      exact ⟨hz, (show z.1 = n from hz) ▸ (show z ∈ T (g z.1) from ha)⟩
    obtain ⟨hf, hb⟩ := good n
    exact ⟨hf.subset hs, (Nat.mul_le_mul hn (ncard_le_ncard hs hf)).trans hb⟩
  obtain ⟨_, ⟨z, hz, rfl⟩, hg⟩ := Ultrafilter.nonempty_of_mem (inter_mem he (grows (i + 1)))
  exact hz.2 (mem_iUnion₂.mpr ⟨i, show i < g z.1 from hg, hz.1⟩)

/-- With a P-point, only a large set of recurring columns can prevent
cofinite capture of infinitely many rows by a small set. -/
theorem capture (hq : IsPPointUltrafilter q) (h : ∀ i, Small q (s i)) (hr : recurring s ∉ q) :
    ∃ A, Small q A ∧ Captures s A .half := by
  obtain ⟨G, hg, he⟩ := diagonal hq.1 h
  have hr' : recurring (fun i ↦ s i \ G) ∉ q := by
    intro hx
    apply hr
    apply mem_of_superset hx
    intro n hn
    change {i | n ∈ many (s i \ G)}.Infinite at hn
    change {i | n ∈ many (s i)}.Infinite
    apply hn.mono
    intro i hi
    exact mem_many.mpr ((mem_many.mp (show n ∈ many (s i \ G) from hi)).mono
      (inter_subset_inter Subset.rfl sdiff_subset))
  obtain ⟨K, hk, hi⟩ := subfamily hq he hr'
  refine ⟨_, hg.union (Small.columns hk), hi.mono fun i hm ↦ ?_⟩
  exact hm.subset fun _ hz ↦
    ⟨⟨hz.1, fun he ↦ hz.2 (.inl he)⟩, fun he ↦ hz.2 (.inr he)⟩

end TopologyByExample.Alpha.Transversal.AllRowsExample
