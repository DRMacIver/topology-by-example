/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Basic
import TopologyByExample.Theorems.MengerNotHurewicz
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Accelerating a dominating scale

At input n iterate the old function n + 1 times starting at n.
The next value can therefore absorb a two-variable function, uniformly
on each initial segment specified by the current value.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

private def speed (u : ℕ → ℕ) (n : ℕ) : ℕ := u^[n + 1] n

private theorem next_le {u : ℕ → ℕ} (hu : StrictMono u) (n : ℕ) :
    u (speed u n) < speed u (n + 1) := by
  unfold speed
  rw [iterate_succ_apply' u (n + 1)]
  exact hu (hu.iterate _ n.lt_succ_self)

private theorem speed_ge {u : ℕ → ℕ} (hu : StrictMono u) (n : ℕ) :
    u n ≤ speed u n := by
  unfold speed
  rw [iterate_succ_apply']
  exact hu.monotone ((hu.iterate _).id_le _)

private theorem compare {u v : ℕ → ℕ} (hu : StrictMono u) (hv : StrictMono v)
    (h : ∀ᶠ n in atTop, u n < v n) : ∀ᶠ n in atTop, speed u n < speed v n := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  refine eventually_atTop.mpr ⟨N, fun n hn ↦ ?_⟩
  suffices aux : ∀ k, u^[k + 1] n < v^[k + 1] n from aux n
  intro k
  induction k with
  | zero => exact hN n hn
  | succ k ih =>
    rw [iterate_succ_apply' u, iterate_succ_apply' v]
    exact (hN _ (hn.trans ((hu.iterate _).id_le _))).trans (hv ih)

/-- Under 𝔟 = 𝔡 we may require fast growth as well as domination. -/
theorem exists_fast (h : boundingNumber = dominatingNumber) : ∃ f, Fast f := by
  obtain ⟨u, hu, ho, hd⟩ := exists_increasing_dominating_scale h
  refine ⟨fun i ↦ speed (u i), fun i ↦ strictMono_nat_of_lt_succ fun n ↦
    ((hu i).id_le _).trans_lt (next_le (hu i) n),
    fun i j hij ↦ compare (hu i) (hu j) (ho i j hij), ?_, ?_⟩
  · intro g
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hd g
    exact ⟨_, mem_range_self i, hi.trans (Eventually.of_forall (speed_ge (hu i)))⟩
  intro g
  choose G hG using fun n : ℕ ↦
    (((finite_Iic n).prod (finite_Iic n)).image g).bddAbove
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hd G
  refine ⟨i, fun j hj ↦ ?_⟩
  have hj' : ∀ᶠ m in atTop, G m ≤ u j m := by
    rcases hj.eq_or_lt with rfl | hl
    · exact hi
    exact hi.trans ((ho i j hl).mono fun _ hn ↦ hn.le)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hj'
  refine eventually_atTop.mpr ⟨N, fun n hn k hk ↦ ?_⟩
  have hle := (hu j).id_le n |>.trans (speed_ge (hu j) n)
  exact (hG _ ⟨(n, k), ⟨hle, hk⟩, rfl⟩).trans
    ((hN _ (hn.trans hle)).trans (next_le (hu j) n).le)

end TopologyByExample.Alpha.Transversal.Band
