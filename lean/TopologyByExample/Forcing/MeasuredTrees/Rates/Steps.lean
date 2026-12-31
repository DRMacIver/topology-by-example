/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Rates.Light
import Mathlib.Tactic.Linarith

/-!
# Choosing cutoffs from light tails

At each stage choose a late member of the sequence of candidates so
the additional loss is at most the difference of two consecutive shares.
Up to the new cutoff the frozen levels protect the previous estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees.Rows

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess Filter Set

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p q r d : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {S : ℕ → ℕ → ℕ → Prop}
  (R : ∀ j, Rows N (measured hV) (S j)) (bad : Set ℕ)
  (ht : ∀ j, (R j).LightTail bad) (h : ArithModel V θ N)
  (hp : (measured hV).P ∈ N) (hl : (measured hV).le ∈ N)

/-- The reader satisfies its loss budget. -/
def Budget (n : ℕ) (p : ZFSet.{u}) (F : Marks) :=
  Ready R p F ∧ Low p (Loss R bad p F univ) (1 - share n)

include ht h hp hl

theorem initial (hr : r ∈ N) (hf : ZFSet.IsFunc ZFSet.omega (measured hV).P r) (xs : List ℕ) :
    ∃ i p, p ∈ N ∧ (measured hV).Le p (apply r (zfNat i)) ∧
      Budget R bad 0 p (xs.map fun j ↦ (j,i)) := by
  obtain ⟨f, hh, hf⟩ := start_many R h hp hl hr hf (xs.map fun j ↦ (j,0))
  obtain ⟨i, hi⟩ := (light_many R bad ht hh (fun i ↦ (hf i).2.2) (1 - share 0)
    (by norm_num [share])).exists
  refine ⟨i, _, (hf i).1, (hf i).2.1, ?_, hi.reduce ((mem_measured hV).mp (hh.1 i)).2
    ?_ le_rfl⟩
  · rintro x hx
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
    exact (hf i).2.2 (j,0) (List.mem_map.mpr ⟨_, hj, rfl⟩)
  rintro t _ ⟨x, hx, m, -, hm, ha⟩
  obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
  exact ⟨(j,0), List.mem_map.mpr ⟨_, hj, rfl⟩, m, hm, Nat.zero_le _, ha⟩

theorem next_budget (e : Numbering V (N ∩ (measured hV).P))
    (hd : d ∈ N) (hd' : (measured hV).IsDense d)
    (hn : p ∈ N) (hp' : p ∈ (measured hV).P) {F : Marks} {n : ℕ}
    (hb : Budget R bad n p F) :
    ∃ q ∈ N, q ∈ (measured hV).P ∧
      Advance e.A (fun _ j ↦ ∃ z ∈ d, (measured hV).Le (e.x j) z) n (mass p) (mass q) ∧
      ∃ i, Budget R bad (n+1) q ((n,i) :: F) := by
  obtain ⟨f, hh, hf⟩ := candidates e R h hp hl hd hd' hn hp' hb.1 n
  have hready (i j : ℕ) : Ready R (f i) ((n,j) :: F) := by
    rintro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    exacts [(hf i).2.2.1, hb.1.mono (hf i).2.1.1 _ hx]
  have hlt : 0 < share n - share (n+1) := by
    have h : 0 < (2⁻¹ : ℝ) ^ (n+2) := by positivity
    rw [share, share, show n + 1 + 2 = n + 2 + 1 by omega, pow_succ _ (n + 2)]
    linarith
  obtain ⟨i, hi⟩ := (light_many R bad ht hh (fun i ↦ hready i 0) _ hlt).exists
  obtain ⟨hq, ha, -, L, he, hf⟩ := hf i
  have hq' := hh.1 i
  have ho := frozen_loss R bad hq' ha.1 hb.2 he hf
  refine ⟨_, hq, hq', ha, i, hready i i, ?_⟩
  rw [show 1 - share (n+1) = (1 - share n) + (share n - share (n+1)) by ring]
  refine ho.union hi ((mem_measured hV).mp hq').2 ?_
  rintro t ⟨x, hx, m, -, hm, ha⟩
  rcases List.mem_cons.mp hx with rfl | hx
  · exact .inr ⟨(n,0), .head _, m, hm, Nat.zero_le _, ha⟩
  rcases Nat.lt_or_ge m i with h | h
  exacts [.inl ⟨_, hx, m, h, hm, ha⟩, .inr ⟨_, .tail _ hx, m, h, hm, ha⟩]

end TopologyByExample.MeasuredTrees.Rows
