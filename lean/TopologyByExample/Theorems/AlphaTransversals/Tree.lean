/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Partitions
public import TopologyByExample.Theorems.AlphaTransversals.Countable
public import TopologyByExample.Theorems.AlphaSums.Sharp

/-!
# Incomparability between the tree and all finite powers above Fin

The nowhere dense ideal is tall. For a partition into nowhere dense
sets, visit every cone while avoiding successively more cells. This is
the weak P property and prevents a reduction from the square of Fin.
The reverse nonreduction follows from the increasing-word space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing

variable (e : ℕ ≃ List ℕ)

/-- One extension of each child of a stem is an infinite antichain. -/
theorem tall_nwd : Tall (nwd e) := by
  intro S hs
  by_cases he : S ∈ nwd e
  · exact ⟨S, Subset.rfl, hs, he⟩
  obtain ⟨v, hv⟩ := (not_mem_nwd e).mp he
  choose f hf hh using fun n ↦ hv (n :: v) ⟨[n], rfl⟩
  have inc {i j : ℕ} (h : e (f i) <:+ e (f j)) : i = j := by
    have he := List.suffix_of_suffix_length_le ((hh i).trans h) (hh j) (by
      rw [List.length_cons, List.length_cons])
    exact (List.cons.inj (he.eq_of_length rfl)).1
  have hfi : Injective f := fun _ _ h ↦ inc (h ▸ List.suffix_rfl)
  refine ⟨range f, range_subset_iff.mpr hf, infinite_range_of_injective hfi, ?_⟩
  intro w
  by_cases h : ∃ i, w <:+ e (f i)
  · obtain ⟨i, hi⟩ := h
    refine ⟨0 :: e (f i), hi.trans ⟨[0], rfl⟩, ?_⟩
    rintro _ ⟨j, rfl⟩ hj
    have h' : i = j := inc ((show e (f i) <:+ 0 :: e (f i) from ⟨[0], rfl⟩).trans hj)
    subst j
    exact Nat.not_succ_le_self _ hj.length_le
  refine ⟨w, List.suffix_rfl, ?_⟩
  rintro _ ⟨i, rfl⟩ hi
  exact h ⟨i, hi⟩

/-- To obtain a dense set meeting each partition cell finitely, avoid
the first n cells while visiting cone n. -/
theorem weakP_nwd : WeakP (nwd e) := by
  intro f hf
  have step (n) : ∃ k, e n <:+ e k ∧ n ≤ f k := by
    obtain ⟨w, hw, hm⟩ := finite_cells (law_nwd e) hf (finite_Iio n) (e n)
    obtain ⟨k, rfl⟩ := e.surjective w
    exact ⟨k, hw, le_of_not_gt fun h ↦ hm k h List.suffix_rfl⟩
  choose g hg he using step
  refine ⟨range g, (not_mem_nwd e).mpr ⟨[], fun w _ ↦ ?_⟩, fun i ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := e.surjective w
    exact ⟨g n, mem_range_self _, hg n⟩
  refine ((finite_Iic i).image g).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, (he n).trans_eq hn, rfl⟩

/-- The tree and the square, cube and all higher finite powers are
pairwise incomparable across the two sides. -/
theorem nwd_incomparable (n : ℕ) :
    ¬ Below (nwd e) (stage (n + 1)) ∧ ¬ Below (stage (n + 1)) (nwd e) := by
  refine ⟨nwd_not_below_stage e _, fun h ↦ (weakP_iff (law_nwd e)).mp (weakP_nwd e) ?_⟩
  exact (show Below (stage 1) (stage (n + 1)) from stage_below_iff.mpr
    (Nat.succ_le_succ (Nat.zero_le _))).trans h

end TopologyByExample.Alpha.Timing
