/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Synchronize

/-!
# Matching blocks by backtracking

In a pair of blocks first traverse the longer one, matching it with a retreat
from the other checkpoint. Then traverse the shorter one, with the first
path retreating into the block just completed. All depths at a stage exceed
all depths at the next stage, so each retreat fits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

variable {n i j k l : ℕ} {d e : Arm}

theorem Matched.symm {p q : Peak} (h : Matched n p q) : Matched n q p :=
  ⟨h.1.symm, by rw [abs_sub_comm]; exact h.2⟩

namespace Sync

private theorem out_back (h₁ : j + l ≤ last n d) (h₂ : k ≤ last n e) (h₃ : l ≤ k)
    (h : ∀ a ≤ l, Matched n (word n d (j + a)) (word n e (k - a))) :
    Sync n d e j k (j + l) (k - l) := by
  induction l with
  | zero => exact refl h₁ h₂ (h 0 le_rfl)
  | succ l ih =>
    have hp := ih (by omega) (by omega) (fun a ha ↦ h a (by omega))
    have he : k - l = k - (l + 1) + 1 := by omega
    refine hp.trans ?_
    rw [he]
    apply opposite (by omega) (by omega)
    · rw [← he]
      exact h l (by omega)
    · exact h (l + 1) le_rfl

private theorem back_back (h₁ : j ≤ last n d) (h₂ : k ≤ last n e) (h₃ : l ≤ j) (h₄ : l ≤ k)
    (h : ∀ a ≤ l, Matched n (word n d (j - a)) (word n e (k - a))) :
    Sync n d e (j - l) (k - l) j k := by
  induction l with
  | zero => exact refl h₁ h₂ (h 0 le_rfl)
  | succ l ih =>
    have hp := ih (by omega) (by omega) (fun a ha ↦ h a (by omega))
    have he : k - l = k - (l + 1) + 1 := by omega
    have he' : j - l = j - (l + 1) + 1 := by omega
    refine trans ?_ hp
    rw [he, he']
    apply parallel (by omega) (by omega)
    · exact h (l + 1) le_rfl
    · rw [← he, ← he']
      exact h l (by omega)

private theorem over_block (hi : i < blocks n) (hk : k = i ∨ k = i + 1)
    (hl : depth n d i ≤ check n e k)
    (hw : ∀ a ≤ depth n d i, word n e (check n e k - a) = stem n k a) :
    Sync n d e (check n d i) (check n e k) (check n d (i + 1)) (check n e k) := by
  have hj := check_lt_last d (show i + 1 ≤ blocks n from hi)
  have hm := check_lt_last e (show k ≤ blocks n by omega)
  have hc := check_succ n d i
  have h₁ : Sync n d e (check n d i) (check n e k)
      (check n d i + depth n d i) (check n e k - depth n d i) := by
    apply out_back (by omega) hm.le hl
    intro a ha
    rw [word_out hi ha, hw a ha]
    rcases hk with rfl | rfl
    · exact .refl _ _
    · exact .stem_step hi a
  have h₂ : Sync n d e (check n d (i + 1) - depth n d i) (check n e k - depth n d i)
      (check n d (i + 1)) (check n e k) := by
    apply back_back hj.le hm.le (by omega) hl
    intro a ha
    rw [word_back hi ha, hw a ha]
    rcases hk with rfl | rfl
    · exact (Matched.stem_step hi a).symm
    · exact .refl _ _
  rw [show check n d (i + 1) - depth n d i = check n d i + depth n d i by omega] at h₂
  exact h₁.trans h₂

private theorem first (hi : i < blocks n) :
    Sync n d e (check n d i) (check n e i) (check n d (i + 1)) (check n e i) := by
  apply over_block hi (.inl rfl)
  · have := depth_lt_lead n d i
    have := lead_le_check n e i
    omega
  · intro a ha
    cases i with
    | zero => exact word_lead e (by have := depth_lt_lead n d 0; omega)
    | succ i =>
      have hi' : i < blocks n := by omega
      exact word_back hi' (ha.trans (depth_decreases e d hi').le)

private theorem second (hi : i < blocks n) (hle : depth n d i ≤ depth n e i) :
    Sync n d e (check n d i) (check n e (i + 1)) (check n d (i + 1)) (check n e (i + 1)) := by
  apply over_block hi (.inr rfl)
  · rw [check_succ]
    omega
  · exact fun a ha ↦ word_back hi (ha.trans hle)

/-- Passage between matching consecutive checkpoints. -/
theorem block_step (hi : i < blocks n) :
    Sync n d e (check n d i) (check n e i) (check n d (i + 1)) (check n e (i + 1)) := by
  rcases le_total (depth n d i) (depth n e i) with h | h
  · exact (first hi).swap.trans (second hi h)
  · exact (first hi).trans (second hi h).swap

private theorem start (n : ℕ) (d e : Arm) : Sync n d e 0 0 (lead n) (lead n) := by
  have h := back_back (lead_lt_last n d).le (lead_lt_last n e).le
    (l := lead n) le_rfl le_rfl
  rw [Nat.sub_self] at h
  apply h
  intro a ha
  rcases ha.eq_or_lt with ha | ha
  · rw [ha, Nat.sub_self, word_zero, word_zero]
    exact .refl _ _
  · rw [word_lead _ ha, word_lead _ ha]
    exact .refl _ _

theorem checkpoints (hi : i ≤ blocks n) :
    Sync n d e 0 0 (check n d i) (check n e i) := by
  induction i with
  | zero => exact start n d e
  | succ i ih => exact (ih (by omega)).trans (block_step hi)

private theorem out_out (h₁ : j + l ≤ last n d) (h₂ : k + l ≤ last n e)
    (h : ∀ a ≤ l, Matched n (word n d (j + a)) (word n e (k + a))) :
    Sync n d e j k (j + l) (k + l) := by
  induction l with
  | zero => exact refl h₁ h₂ (h 0 le_rfl)
  | succ l ih =>
    have hp := ih (by omega) (by omega) (fun a ha ↦ h a (by omega))
    refine hp.trans ?_
    exact parallel (by omega) (by omega) (h l (by omega)) (h (l + 1) le_rfl)

/-- Simultaneous traversal of any two words, allowing backtracking. -/
theorem full (n : ℕ) (d e : Arm) : Sync n d e 0 0 (last n d) (last n e) := by
  refine (checkpoints (d := d) (e := e) (n := n) le_rfl).trans ?_
  apply out_out (l := lead n) le_rfl le_rfl
  intro a ha
  rcases ha.eq_or_lt with rfl | h
  · change Matched n (word n d (last n d)) (word n e (last n e))
    rw [word_last, word_last]
    exact .refl _ _
  rw [word_trail _ h, word_trail _ h]
  exact .refl _ _

end Sync

end TopologyByExample.Hoehn
