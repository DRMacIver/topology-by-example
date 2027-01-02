/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaChoice.Repetitions
public import TopologyByExample.Theorems.AlphaGameHistory
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Full strategies and trees of sequential neighbourhoods

A responder who knows all the offers can reconstruct enough information
from the previous replies alone. One can equivalently prescribe a
sequential neighbourhood of allowed replies at every history of points.
In this formulation it is easy to prevent repetitions and to pass to
countable supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

open Games

variable {X : Type*} [TopologicalSpace X] {x : X} {Q : (ℕ → X) → Prop}

/-- A responder strategy for an arbitrary payoff on point sequences. -/
def Forces (x : X) (Q : (ℕ → X) → Prop) : Prop :=
  ∃ σ : List (Offer x) → Offer x → X, (∀ l A, σ l A ∈ A.val) ∧
    ∀ a : ℕ → Offer x, Q (fun n ↦ σ (past a n) (a n))

/-- The responder can force convergence of the sequence of replies. -/
def History (x : X) : Prop := Forces x (fun u ↦ Tendsto u atTop (𝓝 x))

/-- The responder can force convergence of the range of the replies. -/
def RangeHistory (x : X) : Prop := Forces x (fun u ↦ Converges x (range u))

/-- Prescribing sequential neighbourhoods of possible replies is
equivalent to answering arbitrary offers. -/
theorem forces_iff :
    Forces x Q ↔ ∃ V : List X → Set X, (∀ l, Meets x (V l)) ∧
      ∀ u : ℕ → X, (∀ n, u n ∈ V (past u n)) → Q u := by
  constructor
  · rintro ⟨σ, hs, hw⟩
    have rep (l : List (Offer x)) (z : X) : ∃ A, z ∈ range (σ l) → σ l A = z := by
      by_cases h : z ∈ range (σ l)
      · obtain ⟨A, rfl⟩ := h
        exact ⟨A, fun _ ↦ rfl⟩
      exact ⟨Classical.arbitrary _, fun he ↦ (h he).elim⟩
    choose r hr using rep
    refine ⟨fun l ↦ range (σ (interpret r l)),
      fun _ A ↦ ⟨_, hs _ A, mem_range_self _⟩, fun u hu ↦ ?_⟩
    let a (n) := r (interpret r (past u n)) (u n)
    have he (n) : σ (past a n) (a n) = u n := by
      rw [show past a n = interpret r (past u n) from (interpret_past r u n).symm]
      exact hr _ _ (hu n)
    exact (funext he : (fun n ↦ σ (past a n) (a n)) = u) ▸ hw a
  rintro ⟨V, hv, hw⟩
  choose r hr he using fun l A ↦ hv l A
  refine ⟨fun l ↦ r (interpret r l), fun l A ↦ hr _ A, fun a ↦ hw _ fun n ↦ ?_⟩
  rw [← interpret_past]
  exact he _ _

/-- There is no loss in allowing the strategy to use the history. -/
theorem Markov.history (h : Markov x) : History x := by
  obtain ⟨σ, hs, hw⟩ := h
  refine ⟨fun l ↦ σ l.length, fun _ ↦ hs _, fun a ↦ ?_⟩
  simpa only [past_length] using hw a

/-- The same inclusion for the weaker payoff. -/
theorem RangeMarkov.history (h : RangeMarkov x) : RangeHistory x := by
  obtain ⟨σ, hs, hw⟩ := h
  refine ⟨fun l ↦ σ l.length, fun _ ↦ hs _, fun a ↦ ?_⟩
  simpa only [past_length] using hw a

/-- At each step avoid the finitely many previous replies that need
not occur in every neighbourhood. -/
theorem rangeHistory_iff : RangeHistory x ↔ History x := by
  unfold RangeHistory History
  rw [forces_iff, forces_iff]
  constructor
  · rintro ⟨V, hv, hw⟩
    let U (l : List X) := {z ∈ V l | z ∈ l → z ⤳ x}
    have hu (l) : Meets x (U l) := by
      refine meets_of_cofinite (fun S hs ↦ ?_) fun _ hz ↦
        ⟨(hv l).specializes hz, fun _ ↦ hz⟩
      refine (((hv l).cofinite hs).union l.finite_toSet).subset fun z hz ↦ ?_
      exact or_iff_not_imp_right.mpr fun hn ↦ ⟨hz.1, fun he ↦
        hz.2 ⟨he, fun h ↦ (hn h).elim⟩⟩
    refine ⟨U, hu, fun u hm ↦ tendsto_of_range (hw u fun i ↦ (hm i).1) fun z hz ↦ ?_⟩
    by_cases he : ∃ n, u n = z
    · obtain ⟨n, rfl⟩ := he
      have hp (j) (hj : n < j) : u n ∈ past u j := by
        induction j with
        | zero => omega
        | succ j ih =>
          rw [past, List.mem_cons]
          rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hj) with rfl | h
          · exact .inl rfl
          exact .inr (ih h)
      filter_upwards [eventually_gt_atTop n] with j hj
      intro h
      apply hz
      rw [← h]
      exact (hm j).2 (h.symm ▸ hp j hj)
    exact Eventually.of_forall fun n hn ↦ he ⟨n, hn⟩
  rintro ⟨V, hv, hw⟩
  exact ⟨V, hv, fun u hu ↦ converges_range_of_tendsto (hw u hu)⟩

/-- Controlling convergence by countably many tests is enough for
a strategy with full memory, even on uncountable spaces. -/
theorem history_of_tested (h : CountablyTested x univ) : History x :=
  rangeHistory_iff.mp (rangeMarkov_iff.mpr h).history

end TopologyByExample.Alpha.Choice
