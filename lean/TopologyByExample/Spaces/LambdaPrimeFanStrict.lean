/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaPrimeFan
import all TopologyByExample.Spaces.LambdaPrimeFan

/-!
# Strict Fréchet selection in the fan of a λ′-set

Each row has a limiting centre after thinning. Select a ball from row n
avoiding the first n relevant centres and the first n closed pieces of
the λ′-set away from all limiting centres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Metric

namespace TopologyByExample.LambdaPrimeFan

open OpenProblems.Solutions.TbeOp0149 Point

attribute [local instance] metric

variable {H : Set Cantor}

private theorem select_apex (hh : LambdaPrime H) {A : ℕ → Set (Point H)}
    (h : ∀ n, apex ∈ closure (A n)) :
    ∃ a : ℕ → Point H, (∀ n, a n ∈ A n) ∧ Admissible a := by
  choose u b hu ha hb using fun n ↦ convergent_centres (h n)
  obtain ⟨K, hc, hd, hk⟩ := hh (range b) (countable_range b)
  have avoid (n j : ℕ) : ∀ᶠ k in atTop, ∀ y ∈ K j, y ∉ cell (u n k) :=
    avoid_closed (hu n).1 (hb n) (hc j)
      (fun hm ↦ disjoint_left.mp (hd j) hm (mem_range_self _))
  have omitCentre (n j : ℕ) : ∀ᶠ k in atTop, b j ∈ H → b j ∉ cell (u n k) := by
    by_cases hj : b j ∈ H
    · exact ((hu n).2 _ hj).mono fun _ he _ ↦ he
    exact Eventually.of_forall fun _ h' ↦ (hj h').elim
  have choose_ball (n : ℕ) : ∃ k, radius (u n k) < 1 / ((n : ℝ) + 1) ∧
      (∀ j ≤ n, ∀ y ∈ K j, y ∉ cell (u n k)) ∧
      ∀ j ≤ n, b j ∈ H → b j ∉ cell (u n k) := by
    have h₁ := (eventually_all_finite (finite_Iic n)).mpr fun j _ ↦ avoid n j
    have h₂ := (eventually_all_finite (finite_Iic n)).mpr fun j _ ↦ omitCentre n j
    exact (((hu n).1 _ (by positivity)).and (h₁.and h₂)).exists
  choose k h₁ h₂ h₃ using choose_ball
  refine ⟨fun n ↦ u n (k n), fun n ↦ ha n _, shrink _ h₁, fun y hy ↦ ?_⟩
  by_cases hmem : y ∈ range b
  · obtain ⟨j, rfl⟩ := hmem
    exact (eventually_ge_atTop j).mono fun n hn ↦ h₃ n j hn hy
  obtain ⟨j, hj⟩ := hk y hy hmem
  exact (eventually_ge_atTop j).mono fun n hn ↦ h₂ n j hn _ hj

/-- The λ′ condition suffices for strict Fréchet–Urysohn selection. -/
theorem strict (hh : LambdaPrime H) : StrictlyFrechetUrysohn (Point H) := by
  intro A x hx
  by_cases he : x = apex
  · subst x
    obtain ⟨a, ha, ht⟩ := select_apex hh hx
    exact ⟨a, ha, ht.tendsto⟩
  refine ⟨fun _ ↦ x, fun n ↦ ?_, tendsto_const_nhds⟩
  have ho : IsOpen {x} := fun h ↦ (he (mem_singleton_iff.mp h).symm).elim
  obtain ⟨_, rfl, hA⟩ := mem_closure_iff.mp (hx n) _ ho rfl
  exact hA

end TopologyByExample.LambdaPrimeFan
