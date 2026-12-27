/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle020
public import Mathlib.NumberTheory.Real.Irrational

/-!
# A compact set of cuts for the Cantor staircase

Restricting to points with irrational values removes any need to
choose between the endpoints of a plateau. Closing this set gives
a compact support with a simple self-similar covering.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open CantorCofiniteArcs

/-- The closure of the points where the Cantor function is irrational. -/
def trace : Set ℝ := closure {x | Irrational (cantorFun x)}

theorem compact_trace : IsCompact trace := by
  apply isCompact_Icc.of_isClosed_subset isClosed_closure
  apply closure_minimal _ (isClosed_Icc (a := 0) (b := 1))
  intro x hx
  change Irrational (cantorFun x) at hx
  constructor
  · by_contra! hn
    exact hx ⟨0, by rw [cantorFun_eq_zero hn.le]; norm_num⟩
  · by_contra! hn
    exact hx ⟨1, by rw [cantorFun_eq_one hn.le]; norm_num⟩

theorem trace_values {r : ℝ} (hr : r ∈ Ioo (0 : ℝ) 1) (hi : Irrational r) :
    ∃ x ∈ trace, cantorFun x = r := by
  obtain ⟨x, -, he⟩ := intermediate_value_Icc zero_le_one continuous_cantorFun.continuousOn
    (show r ∈ Icc (cantorFun 0) (cantorFun 1) by
      rw [cantorFun_eq_zero le_rfl, cantorFun_eq_one le_rfl]
      exact Ioo_subset_Icc_self hr)
  exact ⟨x, subset_closure (show Irrational (cantorFun x) by rwa [he]), he⟩

/-- Only the two outer thirds are needed to cover the trace. -/
theorem trace_cover : trace ⊆ (fun t ↦ (t + 0) / 3) '' trace ∪
    (fun t ↦ (t + 2) / 3) '' trace := by
  refine closure_minimal ?_ ((compact_trace.image (by fun_prop)).union
    (compact_trace.image (by fun_prop))).isClosed
  intro x hx
  change Irrational (cantorFun x) at hx
  by_cases h₁ : x ≤ 1 / 3
  · left
    rw [cantorFun_of_le_third h₁] at hx
    refine ⟨3 * x, subset_closure ?_, by ring⟩
    exact Irrational.of_div_natCast 2 (by norm_num; exact hx)
  by_cases h₂ : 2 / 3 < x
  · right
    rw [cantorFun_of_two_thirds_lt h₂] at hx
    refine ⟨3 * x - 2, subset_closure ?_, by ring⟩
    apply Irrational.of_natCast_add 1
    apply Irrational.of_div_natCast 2
    norm_num
    exact hx
  rw [cantorFun_of_mem_Icc ⟨(lt_of_not_ge h₁).le, le_of_not_gt h₂⟩] at hx
  exact (hx ⟨1 / 2, by norm_num⟩).elim

end TopologyByExample.LeftDeletion
