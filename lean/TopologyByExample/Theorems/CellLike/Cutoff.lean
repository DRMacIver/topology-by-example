/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Resolution
import Mathlib.Data.Finset.Max

/-!
# Cutting sums of filtered representatives at a fixed weight

A differential of a sum of representatives is a sum of distinct targets.
For a differential with an arbitrary primitive of filtration p, independence
on the second page rules out first terms of weight at most p+1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset
open scoped symmDiff

namespace Resolution

variable {I : Type*} {B E : SSet.{0}} {f : E ⟶ B} (R : Resolution f I)
  {s : Finset I} {n p N : ℕ} {a : Co E}

/-- An index which is the target of a source with weight at least p. -/
def Reached (p : ℕ) (i : I) : Prop := ∃ j, R.source j ∧ R.dest j = i ∧ p ≤ R.wt j

theorem differential_set (s : Finset I) :
    ∃ t, d (R.combine s) = R.combine t ∧
      ∀ i, i ∈ t ↔ ∃ j ∈ s, R.source j ∧ R.dest j = i := by
  classical
  refine ⟨(s.filter R.source).image R.dest, ?_, ?_⟩
  · have hi : Set.InjOn R.dest (↑(s.filter R.source)) :=
      fun _ hx _ hy ↦ R.inj (mem_filter.mp hx).2 (mem_filter.mp hy).2
    rw [combine, combine, map_sum, sum_image hi]
    have ht : ∑ i ∈ s.filter R.source, d (R.term i) = ∑ i ∈ s, d (R.term i) :=
      sum_filter_of_ne fun i _ h ↦ not_not.mp (fun hn ↦ h (R.cycle hn))
    rw [← ht]
    exact sum_congr rfl fun i hi ↦ R.boundary (mem_filter.mp hi).2
  · intro i
    simp [and_assoc]

theorem below (s : Finset I) (N : ℕ) :
    ∃ t, W f N (R.combine s + R.combine t) ∧ ∀ i, i ∈ t ↔ i ∈ s ∧ R.wt i < N := by
  let t := s.filter (fun i ↦ R.wt i < N)
  refine ⟨t, ?_, fun _ ↦ mem_filter⟩
  have he : R.combine t + R.combine (s.filter (fun i ↦ ¬R.wt i < N)) = R.combine s :=
    sum_filter_add_sum_filter_not _ _ _
  rw [← he, add_comm _ (R.combine t), cancel_left]
  exact R.weight_combine fun i hi ↦ not_lt.mp (mem_filter.mp hi).2

theorem low_targets (hs : R.Level n p s) (N : ℕ) :
    ∃ t, W f N (d (R.combine s) + R.combine t) ∧ R.Below (n + 1) N t ∧
      ∀ i, i ∈ t ↔ (∃ j ∈ s, R.source j ∧ R.dest j = i) ∧ R.wt i < N := by
  obtain ⟨v, hv, hv'⟩ := R.differential_set s
  obtain ⟨t, ht, ht'⟩ := R.below v N
  rw [hv]
  refine ⟨t, ht, ?_, fun i ↦ by rw [ht', hv']⟩
  intro i hi
  obtain ⟨hi, hN⟩ := (ht' i).mp hi
  obtain ⟨j, hj, h, rfl⟩ := (hv' i).mp hi
  exact ⟨by rw [R.degree h, (hs _ hj).1], hN⟩

theorem below_add [DecidableEq I] {t : Finset I} (hs : R.Below n N s) (ht : R.Below n N t) :
    R.Below n N (s ∆ t) := by
  intro i hi
  rcases mem_symmDiff.mp hi with h | h
  · exact hs i h.1
  · exact ht i h.1

theorem force (hi : ∀ k < N, R.Independent n k) (hs : R.Below n N s)
    (ha : W f p a) (he : W f N (d a + R.combine s)) :
    ∀ i ∈ s, p + 2 ≤ R.wt i := by
  intro i hi'
  obtain ⟨j, hj, hmin⟩ := s.exists_min_image R.wt ⟨i, hi'⟩
  suffices p + 2 ≤ R.wt j from this.trans (hmin _ hi')
  by_contra! h
  have hN := (hs j hj).2
  obtain ⟨u, hu, hu'⟩ := R.below s (R.wt j + 1)
  have hl : R.Level n (R.wt j) u := by
    intro k hk
    obtain ⟨hk, hw⟩ := (hu' k).mp hk
    exact ⟨(hs _ hk).1, le_antisymm (Nat.le_of_lt_succ hw) (hmin _ hk)⟩
  have hz : EqF f (R.wt j) (R.wt j - 1) (R.combine u) 0 := by
    refine ⟨_, ha.mono (by omega), ?_⟩
    have hv := (he.mono (Nat.succ_le_of_lt hN)).add hu
    rw [add_zero]
    rwa [add_assoc, cancel_left, add_comm] at hv
  have huj := (hu' j).mpr ⟨hj, Nat.lt_succ_self _⟩
  rw [hi _ hN hl hz] at huj
  exact notMem_empty _ huj

end Resolution

end TopologyByExample.CellLike
