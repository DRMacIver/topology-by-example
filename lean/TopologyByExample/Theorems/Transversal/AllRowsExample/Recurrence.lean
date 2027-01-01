/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.Transversal.Third.Supports
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Recurring infinite sections of overlapping rows

Assign each request a fresh row before taking disjoint subrows.
This order of operations preserves all requested infinite intersections,
even if the input rows coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal

open TopologyByExample.Alpha.Matrix PowerMatrices Timing Triple Third

/-- Simultaneous selection remains possible when the rows overlap. -/
theorem HasFull.simultaneous_unrestricted {X : Type*} [TopologicalSpace X] {x : X}
    {s : ℕ → Set X} (h : HasFull x s) (hs : Rows x s)
    (E : ℕ → Set X) (he : ∀ j, Large s (E j)) :
    ∃ A ⊆ ⋃ i, s i, Converges x A ∧ ∀ j, (A ∩ E j).Infinite := by
  obtain ⟨f, hf, hm⟩ := choose_distinct
    (fun n ↦ {i | (s i ∩ E (Nat.unpair n).1).Infinite}) fun n ↦ he _
  let r (n : ℕ) := s (f n) ∩ E (Nat.unpair n).1
  have hr : Rows x r := fun n ↦ ⟨(hs _).1.mono inter_subset_left, hm n,
    (hs _).2.2.subset inter_subset_left⟩
  obtain ⟨t, ht, hd, hu⟩ := hr.split
  have hh : HasFull x t := h.reindex hs hf fun n ↦ (hu n).trans inter_subset_left
  have hl (j) : Large t (E j) := by
    have hj : Injective (Nat.pair j) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
    apply (infinite_range_of_injective hj).mono
    rintro _ ⟨i, rfl⟩
    have sub : t (Nat.pair j i) ⊆ E j := by
      intro z hz
      have he' := (hu _ hz).2
      rwa [Nat.unpair_pair] at he'
    exact (ht _).2.1.mono fun _ hz ↦ ⟨hz, sub hz⟩
  obtain ⟨A, ha, hc, hi⟩ := hh.simultaneous ht hd E hl
  exact ⟨A, ha.trans (iUnion_subset fun n ↦
    (hu n).trans (inter_subset_left.trans (subset_iUnion s (f n)))), hc, hi⟩

/-- One converging set simultaneously meets each frequently occurring
member of a prescribed list infinitely often. -/
theorem HasFull.meets_large {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    (ht : HasFull x s) (hs : Rows x s) (E : ℕ → Set X) :
    ∃ A, Converges x A ∧ ∀ n, Large s (E n) → (E n ∩ A).Infinite := by
  let L := {n | Large s (E n)}
  by_cases hn : L.Nonempty
  · obtain ⟨e, he⟩ := (to_countable L).exists_eq_range hn
    have hl (j : ℕ) : Large s (E (e j)) := he.symm.subset (mem_range_self j)
    obtain ⟨A, -, ha, hh⟩ := ht.simultaneous_unrestricted hs (E ∘ e) hl
    refine ⟨A, ha, fun n hn ↦ ?_⟩
    obtain ⟨j, rfl⟩ := he.subset hn
    rw [inter_comm]
    exact hh j
  exact ⟨s 0, (hs 0).2.2, fun n hn' ↦ (hn ⟨n, hn'⟩).elim⟩

theorem large_of_recurring {s : ℕ → Set D} {n : ℕ} (hn : n ∈ recurring s) :
    Large s (row n) := by
  change {i | n ∈ many (s i)}.Infinite at hn
  apply hn.mono
  intro i hi
  rw [mem_ofPred_eq, inter_comm]
  exact mem_many.mp hi

/-- For rows on the matrix with a full transversal after every thinning,
one converging set meets each recurring column infinitely. -/
theorem HasFull.recurring_subset {m : Data} {s : ℕ → Set D}
    (ht : HasFull (corner m) s) (hs : Rows (corner m) s) :
    ∃ A, Converges (corner m) A ∧ recurring s ⊆ many A := by
  obtain ⟨A, ha, he⟩ := ht.meets_large hs row
  exact ⟨A, ha, fun n hn ↦ mem_many.mpr (he n (large_of_recurring hn))⟩

end TopologyByExample.Alpha.Transversal
