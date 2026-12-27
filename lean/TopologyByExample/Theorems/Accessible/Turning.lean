/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.BridgeStep

/-!
# Turning selected excursions to the right

Mark a level if the right leg went deeper than the left at an earlier
or equal level and that excursion reached at least the present depth.
At a marked level use the right-contour bridge on the entire excursion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- The data for a simultaneous change of both legs of a lift. -/
structure Plan (t : ℤ → ℤ) (p q : ℕ → ℤ) (l r : ℕ) : Prop where
  /-- The outer contours. -/
  shape : Shape t l r
  /-- Bounds on the left leg of the lift. -/
  first : Band p l r
  /-- Bounds on the right leg of the lift. -/
  second : Band q l r
  /-- Equality of the traces needed for bridging on the right. -/
  traces : trace (right t) = trace (t ∘ q)

/-- A level eligible to be turned, including the witness on the right. -/
def Mark (p q f : ℕ → ℤ) (j : ℤ) : Prop :=
  ∃ b, 0 ≤ b ∧ b ≤ j ∧ depth p b < depth q b ∧ depth f j ≤ depth q b

/-- Adjust one of the legs, using marks common to the pair. -/
def turn (t : ℤ → ℤ) (p q f : ℕ → ℤ) (i : ℕ) : ℤ := by
  classical
  exact if Mark p q f (peak f i) then
    rolled t (peak f i) (depth f (peak f i)) (spanDepth f i) (f i)
  else f i

variable {t : ℤ → ℤ} {p q f : ℕ → ℤ} {l r i : ℕ} {j : ℤ}

theorem turn_eq (h : Mark p q f (peak f i)) :
    turn t p q f i = rolled t (peak f i) (depth f (peak f i)) (spanDepth f i) (f i) := by
  rw [turn, ite_eq_left h]

theorem turn_of_unmarked (h : ¬ Mark p q f (peak f i)) : turn t p q f i = f i := by
  rw [turn, ite_eq_right h]

theorem mark_of_deeper (hj : 0 ≤ j) (h : depth p j < depth q j) : Mark p q q j :=
  ⟨j, hj, le_rfl, h, le_rfl⟩

namespace Plan

variable (h : Plan t p q l r)
include h

theorem ready (hf : Band f l r) (hj : 0 ≤ j) (hm : Mark p q f j) :
    Ready t j (depth f j) := by
  obtain ⟨b, hb, hb', _, hd⟩ := hm
  exact ⟨hj, hf.depth_nonneg hj, h.second.available h.traces hb (hf.depth_nonneg hj) hd,
    fun _ hn he ↦ h.second.window_trace h.traces hb hb' hn (he.trans hd)⟩

theorem turn_nonneg (hf : Band f l r) (hm : Mark p q f (peak f i)) :
    0 ≤ turn t p q f i := by
  rw [turn_eq hm]
  exact (rolled_bound h.shape _ (hf.span_nonneg _) (hf.le_peak le_rfl)).1

theorem le_turn (hf : Band f l r) (i : ℕ) : f i ≤ turn t p q f i := by
  by_cases hm : Mark p q f (peak f i)
  · rw [turn_eq hm]
    exact (rolled_bound h.shape _ (hf.span_nonneg _) (hf.le_peak le_rfl)).2.1
  rw [turn_of_unmarked hm]

theorem changed (hf : Band f l r) (hc : turn t p q f i ≠ f i) :
    Mark p q f (peak f i) ∧ turn t p q f i ≤ reach t (depth f (peak f i)) := by
  have hm : Mark p q f (peak f i) := Classical.byContradiction fun hh ↦ hc (turn_of_unmarked hh)
  rw [turn_eq hm] at hc ⊢
  exact ⟨hm, (rolled_bound h.shape _ (hf.span_nonneg _) (hf.le_peak le_rfl)).2.2 hc⟩

theorem turn_peak (hf : Band f l r) (he : f i = peak f i) : turn t p q f i = f i := by
  by_cases hm : Mark p q f (peak f i)
  · rw [turn_eq hm, hf.span_at_peak he, he, (h.ready hf (hf.peak_nonneg i) hm).rolled_peak h.shape]
  exact turn_of_unmarked hm

theorem turn_value (hf : Band f l r) (i : ℕ) : t (turn t p q f i) = t (f i) := by
  by_cases hm : Mark p q f (peak f i)
  · rw [turn_eq hm]
    exact (h.ready hf (hf.peak_nonneg i) hm).rolled_value h.shape (hf.span_nonneg i)
      (hf.span_bounds i).2 (by have := (hf.span_bounds i).1; omega) (hf.le_peak le_rfl)
  rw [turn_of_unmarked hm]

theorem turn_leg (hf : Band f l r) : Leg (turn t p q f) := by
  refine ⟨(h.turn_peak hf (hf.zero.trans hf.peak_zero.symm)).trans hf.zero, fun i ↦ ?_⟩
  rcases (hf.peak_mono i.le_succ).eq_or_lt with he | he
  · by_cases hm : Mark p q f (peak f i)
    · rw [turn_eq hm, turn_eq (show Mark p q f (peak f (i + 1)) from he ▸ hm), ← he]
      exact hf.rolled_step h.shape he.symm rfl le_rfl (by omega) _ rfl
        (h.ready hf (hf.peak_nonneg _) hm)
    rw [turn_of_unmarked hm,
      turn_of_unmarked (show ¬ Mark p q f (peak f (i + 1)) from he ▸ hm)]
    exact hf.step _
  obtain ⟨hi, hi'⟩ := hf.peak_step he
  rw [h.turn_peak hf hi, h.turn_peak hf hi']
  exact hf.step _

theorem turn_band (hf : Band f l r) : Band (turn t p q f) l r := by
  refine ⟨h.turn_leg hf, fun i ↦ ?_⟩
  by_cases he : turn t p q f i = f i
  · rw [he]; exact hf.stay _
  obtain ⟨hm, hh⟩ := h.changed hf he
  exact ⟨(hf.stay i).1.trans (h.le_turn hf i),
    hh.trans (Int.ofNat_le.mpr ((h.ready hf (hf.peak_nonneg _) hm).reach_le h.shape))⟩

end Plan

end TopologyByExample.Accessible
