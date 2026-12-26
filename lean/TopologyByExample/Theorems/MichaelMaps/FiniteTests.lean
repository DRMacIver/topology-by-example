/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Digits
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Finite digit tests on a countable subset

A finite search suffices at each marked index, with a bound depending
on the index. For a given countable set, one list of bounds covers all
its points lying in the plane with infinitely many even digits on.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

open scoped OnePoint

/-- Test a marker, the preceding odd digits and a finite window of even digits. -/
def hit (i m : ℕ) : Set Bits :=
  marked i ∩ (⋂ k ∈ Iio i, {x : Bits | x (2 * k + 1) ≠ true}) ∩
    ⋃ j ∈ Icc i m, {x : Bits | x (2 * j) = true}

theorem hit_clopen (i m : ℕ) : IsClopen (hit i m) := by
  apply IsClopen.inter
  · exact (marked_clopen i).inter ((finite_Iio _).isClopen_biInter fun k _ ↦
      (bit_clopen _).compl)
  · exact (finite_Icc _ _).isClopen_biUnion fun j _ ↦ bit_clopen _

theorem hit_iff {x : Bits} {i m : ℕ} :
    x ∈ hit i m ↔ x ∈ marked i ∧ bounded x (i + 1 : ℕ) ∧
      ∃ j ∈ Icc i m, x (2 * j) = true := by
  rw [hit, mem_inter_iff, mem_inter_iff, and_assoc, bounded_succ]
  refine and_congr Iff.rfl (and_congr mem_iInter₂ ⟨fun h ↦ ?_, fun h ↦ ?_⟩)
  · obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp h
    exact ⟨j, hj, he⟩
  · obtain ⟨j, hj, he⟩ := h
    exact mem_iUnion₂.mpr ⟨j, hj, he⟩

theorem hit_subset {i m : ℕ} : hit i m ⊆ rows (i + 1) := by
  intro x hx
  obtain ⟨hi, _, j, hj, he⟩ := hit_iff.mp hx
  exact ⟨hi, j, hj.1, he⟩

/-- For any countable set, choose one finite search window at each
position. These tests capture all of its points needing nonzero heights. -/
theorem exists_windows {K : Set Bits} (hk : K.Countable) :
    ∃ h : ℕ → ℕ, K ∩ (plane ∩ frequent) ⊆ ⋃ i, hit i (h i) := by
  let S := K ∩ (plane ∩ frequent)
  rcases S.eq_empty_or_nonempty with hs | hs
  · exact ⟨fun _ ↦ 0, hs.subset.trans (empty_subset _)⟩
  obtain ⟨f, hf⟩ := (hk.mono (show S ⊆ K from inter_subset_left)).exists_eq_range hs
  have ht (n) : f n ∈ S := hf.symm.subset (mem_range_self _)
  have he (n : ℕ) : ∃ i ≥ n, f n ∈ marked i ∧ ∃ j ≥ i, f n (2 * j) = true := by
    obtain ⟨k, hk, hfk⟩ := (ht n).2.2 n
    exact ⟨k + 1, hk.trans (Nat.le_succ _), hfk, (ht n).2.2 _⟩
  choose i hi hm j hj hf' using he
  let h (a : ℕ) := (Finset.range (a + 1)).sup j
  refine ⟨h, fun x hx ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hf.subset hx
  refine mem_iUnion.mpr ⟨i n, hit_iff.mpr ⟨hm n, ?_, j n, ⟨hj n, ?_⟩, hf' n⟩⟩
  · exact bounded_succ.mpr fun k _ ↦ (ht n).2.1 k
  · exact Finset.le_sup (f := j) (Finset.mem_range.mpr (Nat.lt_succ_of_le (hi n)))

end TopologyByExample.MichaelMaps
