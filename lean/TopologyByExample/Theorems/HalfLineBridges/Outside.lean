/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Exceptions
import Mathlib.Tactic.Linarith

/-!
# Regular points away from the centres

In finite strip coordinates a point either lies in a numbered
interval or is in a gap, apart from a countable set of endpoints.
The points lacking closed neighbourhood bases in the union of
the two circles thus form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

variable {X : Type} [TopologicalSpace X] [T1Space X] (T : Layout X) [Countable T.leaf]

theorem on_first (h : Realizes T) {t : ℝ} (he : first T t ∉ exceptions T) :
    RegularPoint (first T t) := by
  by_cases hg : ∀ e : T.leaf × Bool, t ∉ Icc (offset e 0) (offset e 4)
  · exact regular_first_gap T h hg
  push Not at hg
  obtain ⟨e, he'⟩ := hg
  let s := t - 8 * number e
  have hs : s ∈ Icc (0 : ℝ) 4 := by
    unfold offset at he'
    unfold s
    constructor <;> linarith [he'.1, he'.2]
  have heq : first T t = blocks T (block e s) :=
    congrArg (first T) (show t = 8 * number e + s by unfold s; linarith)
  rw [heq]
  exact regular_inner T h e hs (fun hv ↦ he (Or.inl (.inr
    (mem_iUnion.mpr ⟨e, s, hv, heq.symm⟩))))

theorem on_second (h : Realizes T) {t : ℝ} (he : second T t ∉ exceptions T) :
    RegularPoint (second T t) := by
  by_cases hg : ∀ ij : T.leaf × T.leaf, t ∉ Icc (offset ij (-1)) (offset ij 1)
  · exact regular_second_gap T h hg
  push Not at hg
  obtain ⟨ij, he'⟩ := hg
  let s := t - 8 * number ij
  have hs : s ∈ Icc (-1 : ℝ) 1 := by
    unfold offset at he'
    unfold s
    constructor <;> linarith [he'.1, he'.2]
  have heq : second T t = bridges T (block ij s) :=
    congrArg (second T) (show t = 8 * number ij + s by unfold s; linarith)
  have hu : s ∉ ({-1, 0, 1} : Set ℝ) :=
    fun hv ↦ he (.inr (mem_iUnion.mpr ⟨ij, s, hv, heq.symm⟩))
  rw [heq]
  refine regular_shared T h ((shared T _).mpr ?_) (mem_range_self _)
  rcases lt_trichotomy s 0 with hl | hh | hr
  · have hl' : -1 < s := lt_of_le_of_ne hs.1 (fun e ↦ hu (.inl e.symm))
    exact ⟨(ij, false, ⟨s, hl', hl⟩), rfl⟩
  · exact (hu (.inr (.inl hh))).elim
  have hr' : s < 1 := lt_of_le_of_ne hs.2 (fun e ↦ hu (.inr (.inr e)))
  refine ⟨(ij, true, ⟨-s, by linarith, neg_neg_of_pos hr⟩), ?_⟩
  change block ij (- -s) = block ij s
  rw [neg_neg]

theorem outside (h : Realizes T) {y : Space T}
    (hy : y ∉ range (embed T)) (he : y ∉ exceptions T) : RegularPoint y := by
  rcases cases_cover T y with hx | ⟨v, rfl⟩ | ⟨v, rfl⟩
  · exact (hy hx).elim
  · have hv : v ∈ range strip := by
      rw [range_strip]
      rintro (rfl : v = pole)
      exact he (.inl (.inl (.inl rfl)))
    obtain ⟨t, rfl⟩ := hv
    exact on_first T h he
  have hv : v ∈ range strip := by
    rw [range_strip]
    rintro (rfl : v = pole)
    exact he (.inl (.inl (.inr rfl)))
  obtain ⟨t, rfl⟩ := hv
  exact on_second T h he

theorem few_irregular (h : Realizes T) :
    {y | y ∉ range (embed T) ∧ ¬RegularPoint y}.Countable :=
  (exceptions_countable T).mono fun _ hy ↦ by
    by_contra he
    exact hy.2 (outside T h hy.1 he)

end Bands

end TopologyByExample.HalfLineBridges
