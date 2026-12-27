/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Bridge
public import TopologyByExample.Theorems.OpenI0.Circle
import Mathlib.Tactic.Linarith

/-!
# Characters on the union of two sets

Given a neighbourhood of the identity there is a smaller one such that
bounded approximation of characters on the two pieces in the smaller
neighbourhood implies the same on the union in the given neighbourhood.
Take a small root of the character and use one bridge for each factor.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


open Metric

variable {E : Set ℤ} {S T : Set E} {V W : Set Circle}

theorem Characters.mono (h : Characters S V) (hs : V ⊆ W) : Characters S W := by
  obtain ⟨C, hc, h⟩ := h
  refine ⟨C, hc, fun z ε hε ↦ ?_⟩
  obtain ⟨p, hp, hm, he⟩ := h z ε hε
  exact ⟨p, hp.mono hs, hm, he⟩

theorem union_roots {r δ : ℝ} (hr : 0 < r) (hδ : 0 < δ) (hdr : δ ≤ r)
    (hs : Characters S (ball 1 δ)) (ht : Characters T (ball 1 δ)) (k : ℕ) :
    ∃ A ≥ (0 : ℝ), ∀ t ∈ ball (1 : Circle) r, ∀ ε > 0,
      Fits (S ∪ T) (ball 1 (r + k * δ)) (fun n ↦ wave (t ^ k) n.val) A ε := by
  obtain ⟨C, hc, hs⟩ := hs
  obtain ⟨D, hd, ht⟩ := ht
  induction k with
  | zero =>
    refine ⟨1, zero_le_one, fun t _ ε hε ↦ ⟨Trig.atom 1,
      Trig.inside_atom (mem_ball_self (by simpa using hr)), (Trig.mass_atom _).le, ?_⟩⟩
    intro n _
    simpa using hε.le
  | succ k ih =>
    obtain ⟨A, ha, hi⟩ := ih
    refine ⟨C + (A + C) * D, add_nonneg hc (mul_nonneg (add_nonneg ha hc) hd),
      fun t htr ε hε ↦ ?_⟩
    obtain ⟨η, hη, he⟩ := exists_pos_mul_lt hε (1 + 2 * (1 + D) + (A + C))
    obtain ⟨Q, hq, hqm, hqe⟩ := hi t htr η hη
    obtain ⟨L, hl, hlm, hle⟩ := hs (t ^ k) η hη
    obtain ⟨M, hm, hmm, hme⟩ := ht t η hη
    have hle' : r ≤ r + k * δ := le_add_of_nonneg_right (by positivity)
    refine ⟨Trig.bridge t Q L M, Trig.bridge_inside (ball_subset_ball hle' htr) hq hl hm
      (ball_subset_ball (hdr.trans hle')) ?_, Trig.bridge_mass t Q L M hqm hlm hmm, ?_⟩
    · intro x hx y hy
      rw [mem_ball, Nat.cast_succ, add_mul, one_mul, ← add_assoc]
      exact (dist_mul _ _).trans_lt (add_lt_add (mem_ball.mp hx) (mem_ball.mp hy))
    intro n hn
    simp only [pow_succ, wave_mul]
    exact (Trig.bridge_bound _ _ _ _ _ _ hqm hlm hmm hη.le (hqe _ hn)
      ((mem_union _ _ _ |>.mp hn).imp (hle _) (hme _))).trans he.le

theorem union_neighborhood (hv : V ∈ 𝓝 (1 : Circle)) :
    ∃ W ∈ 𝓝 (1 : Circle), ∀ S T : Set E, Characters S W → Characters T W →
      Characters (S ∪ T) V := by
  obtain ⟨s, hs, hsub⟩ := Metric.mem_nhds_iff.mp hv
  let r := s / 2
  have hr : 0 < r := half_pos hs
  obtain ⟨N, hn⟩ := exists_small_roots hr
  let δ := r / (N + 1 : ℝ)
  have hδ : 0 < δ := by unfold δ; positivity
  have he : (N + 1 : ℝ) * δ = r := mul_div_cancel₀ _ (by positivity)
  have hnd : 0 ≤ N * δ := by positivity
  have hd : δ ≤ r := by linarith
  have hsize : r + N * δ ≤ s := by unfold r at *; linarith
  refine ⟨ball 1 δ, ball_mem_nhds _ hδ, fun S T hS hT ↦ ?_⟩
  apply Characters.mono _ ((ball_subset_ball hsize).trans hsub)
  obtain ⟨A, ha, hA⟩ := union_roots hr hδ hd hS hT N
  refine ⟨A, ha, fun z ↦ ?_⟩
  obtain ⟨t, ht, rfl⟩ := hn z
  exact hA t ht

end
end TopologyByExample.OpenI0
