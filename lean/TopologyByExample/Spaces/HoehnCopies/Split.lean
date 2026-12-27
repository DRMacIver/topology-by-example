/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Intermediate
import Mathlib.Tactic.Linarith

/-!
# Two disjoint approximations of each sufficiently late fold

The number of blocks controls the error at the varying blue marks.
First choose this number large enough. The winding spacing and then
the gaps between the arms can be chosen arbitrarily small afterwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn OdSpace

variable {ε : ℝ}

private theorem block_bound (n : ℕ) : n < blocks n := by
  induction n with
  | zero => norm_num [blocks]
  | succ n ih =>
    have hh : 2 ≤ blocks n := by
      have : 0 < (2 : ℕ) ^ n := by positivity
      unfold blocks
      omega
    rw [show blocks (n + 1) = blocks n * 2 by simp [blocks, pow_succ, mul_assoc]]
    omega

private theorem late (hε : 0 < ε) : ∃ N : ℕ, ∀ n ≥ N, 4 / (blocks n : ℝ) < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (4 / ε)
  refine ⟨N, fun n hn ↦ (div_lt_iff₀ (count_pos n)).mpr ?_⟩
  rw [mul_comm]
  exact (div_lt_iff₀ hε).mp (hN.trans (Nat.cast_lt.mpr (hn.trans_lt (block_bound n))))

/-- Two disjoint charts shadowing the same bonding map. -/
theorem split_fold (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ∃ F : Bool → Chart,
      (∀ b x, dist ((F b).draw x) (fan (fold n x)) < ε) ∧
      ∀ x y, (F false).draw x ≠ (F true).draw y := by
  have h : 0 < ε / 3 := by positivity
  obtain ⟨N, hN⟩ := late h
  refine ⟨N, fun n hn ↦ ?_⟩
  obtain ⟨δ, hδ, hl, hs⟩ := shadows_exists n h
  obtain ⟨η, hη, hu, hg⟩ := choose_gap n hδ hl h
  obtain ⟨F, hf⟩ := intermediate n hδ hl hη hu
  refine ⟨F, fun b x ↦ ?_, fun x y ↦ ?_⟩
  · obtain ⟨d, r, hr, rfl⟩ := exists_leg x
    have ht := phase_mem n d hr
    have he := hs.aligned d (altitude_align n hη b _) ht
    rw [phase_track _ _ hr] at he
    rw [hf _ _ _ hr]
    exact (dist_triangle _ _ _).trans_lt
      ((add_lt_add (hg b d _ ht) he).trans (by linarith [hN n hn]))
  obtain ⟨d, r, hr, rfl⟩ := exists_leg x
  obtain ⟨e, s, hs, rfl⟩ := exists_leg y
  rw [hf _ _ _ hr, hf _ _ _ hs]
  have ht := phase_mem n d hr
  have hw := phase_mem n e hs
  exact fun he ↦ tracePoint_ne hη hu d e ht hw
    (wind_inj n hδ hl (openStrip_subset _ (tracePoint_mem hη hu false d ht))
      (openStrip_subset _ (tracePoint_mem hη hu true e hw)) he)

namespace Chart

/-- Refine any chart by two disjoint drawings, on every sufficiently
large common choice of the next bonding map. -/
theorem split (E : Chart) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ∃ F : Bool → Chart,
      (∀ b x, dist ((F b).draw x) (E.draw (fold n x)) < ε) ∧
      ∀ x y, (F false).draw x ≠ (F true).draw y := by
  obtain ⟨ρ, hρ, hr⟩ := E.tolerance hε
  obtain ⟨N, hn⟩ := split_fold hρ
  refine ⟨N, fun n hN ↦ ?_⟩
  obtain ⟨F, hf, hd⟩ := hn n hN
  have hh (b : Bool) (x : T) := hr (fold n x) _ (hf b x)
  exact ⟨fun b ↦ E.compose (F b) (fun x ↦ (hh b x).1), fun b x ↦ (hh b x).2,
    fun x y he ↦ hd x y (E.inj (hh false x).1 (hh true y).1 he)⟩

end Chart

end TopologyByExample.HoehnCopies
