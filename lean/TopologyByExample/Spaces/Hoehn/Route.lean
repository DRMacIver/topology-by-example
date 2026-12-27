/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Clock
public import TopologyByExample.Spaces.Hoehn.Words
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Continuous routes on the star

Each pair of consecutive letters defines a path via the hub. Reading the word
takes two time units per step, with the hub visits at odd times.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

variable {n j : ℕ} {d : Arm} {s : ℝ}

/-- One passage from a letter to the next, through the common hub. -/
def arc (p q : Peak) (s : ℝ) : T :=
  if s ≤ 1 then leg p.arm (p.radius (1 - s)) else leg q.arm (q.radius (s - 1))

@[fun_prop] theorem continuous_arc (p q : Peak) : Continuous (arc p q) := by
  apply continuous_if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
  intro s hs
  simp [hs]

@[simp] theorem arc_zero (p q : Peak) : arc p q 0 = p.point := by simp [arc, Peak.point]
@[simp] theorem arc_one (p q : Peak) : arc p q 1 = origin 5 := by simp [arc]
@[simp] theorem arc_two (p q : Peak) : arc p q 2 = q.point := by norm_num [arc, Peak.point]

theorem arc_left (p q : Peak) (hs : 0 ≤ s) :
    arc p q (1 - s) = leg p.arm (p.radius s) := by
  rw [arc, ite_eq_left (by linarith), sub_sub_cancel]

theorem arc_right (p q : Peak) (hs : 0 ≤ s) :
    arc p q (1 + s) = leg q.arm (q.radius s) := by
  rcases hs.eq_or_lt with h | h
  · simp [← h]
  · rw [arc, ite_eq_right (by linarith), add_sub_cancel_left]

theorem arc_reverse (p q : Peak) (s : ℝ) : arc p q (2 - s) = arc q p s := by
  rcases lt_trichotomy s 1 with h | h | h
  · rw [arc, arc, ite_eq_right (by linarith), ite_eq_left h.le,
      show 2 - s - 1 = 1 - s by ring]
  · rw [h, show (2 : ℝ) - 1 = 1 by ring, arc_one, arc_one]
  · rw [arc, arc, ite_eq_left (by linarith), ite_eq_right h.not_ge,
      show 1 - (2 - s) = s - 1 by ring]

/-- The path through the first `m + 1` marks, with arbitrary continuation outside
the time interval from zero to `2 * m`. -/
def route (w : ℕ → Peak) : ℕ → ℝ → T
  | 0, _ => (w 0).point
  | m + 1, t => if t ≤ 2 * (m : ℝ) then route w m t
      else arc (w m) (w (m + 1)) (t - 2 * (m : ℝ))

@[simp] theorem route_zero (w : ℕ → Peak) (m : ℕ) : route w m 0 = (w 0).point := by
  induction m with
  | zero => rfl
  | succ m ih => rw [route, ite_eq_left (by positivity), ih]

@[simp] theorem route_end (w : ℕ → Peak) (m : ℕ) :
    route w m (2 * (m : ℝ)) = (w m).point := by
  cases m with
  | zero => rfl
  | succ m =>
    rw [route, Nat.cast_succ, ite_eq_right (by linarith),
      show 2 * ((m : ℝ) + 1) - 2 * m = 2 by ring, arc_two]

@[fun_prop] theorem continuous_route (w : ℕ → Peak) (m : ℕ) : Continuous (route w m) := by
  induction m with
  | zero => exact continuous_const
  | succ m ih =>
    rw [show route w (m + 1) = fun t ↦ if t ≤ 2 * (m : ℝ) then route w m t
        else arc (w m) (w (m + 1)) (t - 2 * (m : ℝ)) from funext fun t ↦ route.eq_2 w t m]
    apply continuous_if_le (by fun_prop) (by fun_prop) ih.continuousOn (by fun_prop)
    intro t ht
    simp [ht]

theorem route_step (w : ℕ → Peak) {m : ℕ} (h : j < m) (hs : s ∈ Icc 0 2) :
    route w m (2 * (j : ℝ) + s) = arc (w j) (w (j + 1)) s := by
  induction m with
  | zero => omega
  | succ m ih =>
    rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ h) with rfl | hj
    · rcases hs.1.eq_or_lt with h | h
      · rw [← h, add_zero, route, ite_eq_left le_rfl, route_end, arc_zero]
      · rw [route, ite_eq_right (by linarith), add_sub_cancel_left]
    · have he : (j : ℝ) + 1 ≤ m := by exact_mod_cast hj
      rw [route, ite_eq_left (by linarith [hs.2]), ih hj]

/-- The route for the whole word on arm `d`. -/
def track (n : ℕ) (d : Arm) := route (word n d) (last n d)

@[fun_prop] theorem continuous_track (n : ℕ) (d : Arm) : Continuous (track n d) :=
  continuous_route _ _

theorem track_step (hj : j < last n d) (hs : s ∈ Icc 0 2) :
    track n d (2 * (j : ℝ) + s) = arc (word n d j) (word n d (j + 1)) s :=
  route_step _ hj hs

theorem track_letter (hj : j ≤ last n d) :
    track n d (2 * (j : ℝ)) = (word n d j).point := by
  rcases hj.eq_or_lt with he | he
  · rw [he, track, route_end]
  · simpa using track_step he (s := 0) ⟨le_rfl, by norm_num⟩

theorem track_hub (hj : j < last n d) : track n d (2 * (j : ℝ) + 1) = origin 5 := by
  rw [track_step hj ⟨by norm_num, by norm_num⟩, arc_one]

theorem track_left (hj : j < last n d) (hs : s ∈ Icc 0 1) :
    track n d (2 * (j : ℝ) + 1 - s) = leg (word n d j).arm ((word n d j).radius s) := by
  rw [add_sub_assoc, track_step hj ⟨by linarith [hs.2], by linarith [hs.1]⟩, arc_left _ _ hs.1]

theorem track_right (hj : j < last n d) (hs : s ∈ Icc 0 1) :
    track n d (2 * (j : ℝ) + 1 + s) =
      leg (word n d (j + 1)).arm ((word n d (j + 1)).radius s) := by
  rw [add_assoc, track_step hj ⟨by linarith [hs.1], by linarith [hs.2]⟩, arc_right _ _ hs.1]

end TopologyByExample.Hoehn
