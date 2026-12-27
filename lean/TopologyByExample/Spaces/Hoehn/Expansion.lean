/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Traversal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Expanding an edge by a turning word

Under the next fold an old edge gives a walk through the new graph. The walk
starts at the old outer vertex, and its first letter can be truncated. The
other letters and the intervening hub vertices are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

variable {F : T → T} {x y : T} {d : Arm} {t : ℝ} {j n : ℕ}

/-- The parameter of a letter, truncated to the old parameter at the terminal end. -/
def height (n : ℕ) (d : Arm) (t : ℝ) (j : ℕ) :=
  if j = 0 then t else (word n d j).t

theorem height_mem (n : ℕ) (d : Arm) (ht : t ∈ Icc (0 : ℝ) 1) (j : ℕ) :
    height n d t j ∈ Icc (0 : ℝ) 1 := by
  rw [height]
  split
  · exact ht
  · exact ⟨(word n d j).pos.le, (word n d j).le⟩

theorem height_le (n : ℕ) (d : Arm) (ht : t ∈ Icc (0 : ℝ) 1) (j : ℕ) :
    height n d t j ≤ (word n d j).t := by
  rw [height]
  split_ifs with h
  · rw [h, word_zero]
    exact ht.2
  · exact le_rfl

namespace Traversal

variable (e : Traversal F x y d t)

/-- Vertices of the expanded walk. -/
def walk (e : Traversal F x y d t) (n : ℕ) (k : ℕ) :=
  if k = 0 then y else e.p (input n d k)

@[simp] theorem walk_zero (n : ℕ) : e.walk n 0 = y := ite_eq_left rfl

theorem walk_odd (n j : ℕ) :
    e.walk n (2 * j + 1) = e.p (input n d (2 * (j : ℝ) + 1)) := by
  simp [walk]

theorem walk_even (n : ℕ) (hj : 0 < j) :
    e.walk n (2 * j) = e.p (input n d (2 * (j : ℝ))) := by
  rw [walk, ite_eq_right (by omega)]
  push_cast
  rfl

@[simp] theorem walk_end (n : ℕ) : e.walk n (2 * last n d) = x := by
  rw [e.walk_even _ (by have := last_large n d; omega), ← total, input_end, e.start]

theorem walk_left (hj : j < last n d) :
    Edge (fold n ∘ F) (e.walk n (2 * j + 1)) (e.walk n (2 * j)) := by
  let a := word n d j
  let s (r : ℝ) := 2 * (j : ℝ) + 1 - a.clock r
  have hc : Continuous (fun r ↦ e.p (input n d (s r))) :=
    e.cont.comp ((continuous_input n d).comp (by unfold s; fun_prop))
  refine ⟨a.arm, height n d t j, ⟨⟨height_mem _ _ e.bound _, _, hc, ?_, ?_, ?_⟩⟩⟩
  · simp [s, e.walk_odd]
  · by_cases h : j = 0
    · subst j
      have hs : s (1 + height n d t 0) = time n d (1 + t) := by
        simp only [s, a, height, ↓reduceIte, time_tail _ _ (tail_mem e.bound).1,
          word_zero, Peak.clock_tip, Nat.cast_zero, mul_zero, zero_add]
      rw [hs, input_time, e.finish, e.walk_zero]
    · rw [e.walk_even _ (by omega)]
      simp [s, height, h, a]
  · intro r hr
    have hcl := a.clock_mem (r := r)
      ⟨hr.1, hr.2.trans (add_le_add_right (height_le n d e.bound j) _)⟩
    have hs : time n d (1 + t) ≤ s r := by
      rw [time_tail _ _ (tail_mem e.bound).1]
      by_cases h : j = 0
      · subst j
        simp only [s, a, word_zero, Peak.clock_tip, Nat.cast_zero, mul_zero, zero_add]
        have hr' : r ≤ 1 + t := hr.2
        linarith
      · have hj' : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr h
        unfold s
        linarith [e.bound.1, hcl.2]
    have ht : s r ∈ Icc 0 (total n d) := by
      have hu := letter_bound n d (show j + 1 ≤ last n d from hj)
      push_cast at hu
      exact ⟨(time_mem _ _ (radius_mem e.bound)).1.trans hs, by unfold s; linarith [hcl.1]⟩
    have hm : input n d (s r) ∈ Icc 0 (1 + t) :=
      ⟨(input_mem n d ht).1, (input_antitone _ _ hs).trans (input_time _ _ _).le⟩
    change fold n (F (e.p (input n d (s r)))) = leg a.arm r
    rw [e.trace _ hm, fold_input ht, track_left hj hcl]
    exact congrArg (leg a.arm) (a.radius_clock _)

theorem walk_right (hj : j < last n d) :
    Edge (fold n ∘ F) (e.walk n (2 * j + 1)) (e.walk n (2 * (j + 1))) := by
  let a := word n d (j + 1)
  let s (r : ℝ) := 2 * (j : ℝ) + 1 + a.clock r
  have hc : Continuous (fun r ↦ e.p (input n d (s r))) :=
    e.cont.comp ((continuous_input n d).comp (by unfold s; fun_prop))
  refine ⟨a.arm, a.t, ⟨⟨⟨a.pos.le, a.le⟩, _, hc, ?_, ?_, ?_⟩⟩⟩
  · simp [s, e.walk_odd]
  · rw [e.walk_even _ (by omega)]
    have hs : s (1 + a.t) = 2 * ((j + 1 : ℕ) : ℝ) := by
      unfold s
      rw [a.clock_end, Nat.cast_add, Nat.cast_one]
      ring
    rw [hs]
  · intro r hr
    have hcl := a.clock_mem hr
    have hn : 1 / 2 ≤ s r := by unfold s; linarith [Nat.cast_nonneg (α := ℝ) j, hcl.1]
    have ht : s r ∈ Icc 0 (total n d) := by
      have hu := letter_bound n d (show j + 1 ≤ last n d from hj)
      push_cast at hu
      exact ⟨by linarith, by unfold s; linarith [hcl.2]⟩
    have hm : input n d (s r) ∈ Icc 0 (1 + t) :=
      ⟨(input_mem n d ht).1, (input_inner n d hn).trans (tail_mem e.bound).1⟩
    change fold n (F (e.p (input n d (s r)))) = leg a.arm r
    rw [e.trace _ hm, fold_input ht, track_right hj hcl]
    exact congrArg (leg a.arm) (a.radius_clock _)

theorem walk_mark (hj : j ≤ last n d) :
    (fold n ∘ F) (e.walk n (2 * j)) = leg (word n d j).arm (1 + height n d t j) := by
  by_cases hz : j = 0
  · subst j
    rw [Nat.mul_zero, e.walk_zero, comp_apply, e.end_eq, fold_tail _ _ (tail_mem e.bound),
      word_zero]
    rfl
  have h : 2 * (j : ℝ) ∈ Icc 0 (total n d) := ⟨by positivity, letter_bound _ _ hj⟩
  have hj' : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hz
  have hm : input n d (2 * j) ∈ Icc 0 (1 + t) :=
    ⟨(input_mem _ _ h).1, (input_inner _ _ (by linarith)).trans (tail_mem e.bound).1⟩
  rw [e.walk_even _ (by omega), comp_apply, e.trace _ hm, fold_input h, track_letter hj,
    height, ite_eq_right hz]
  rfl

theorem walk_outer (hj : j ≤ last n d) :
    Outer ((fold n ∘ F) (e.walk n (2 * j))) (word n d j).arm :=
  ⟨_, height_mem _ _ e.bound _, e.walk_mark hj⟩

theorem walk_step (hj : j < 2 * last n d) :
    Edge (fold n ∘ F) (e.walk n j) (e.walk n (j + 1)) ∨
    Edge (fold n ∘ F) (e.walk n (j + 1)) (e.walk n j) := by
  have h : j / 2 < last n d := by omega
  rcases show 2 * (j / 2) = j ∨ 2 * (j / 2) + 1 = j by omega with he | he
  · right
    simpa only [he] using e.walk_left h
  · left
    simpa only [he, show 2 * (j / 2 + 1) = j + 1 by omega] using e.walk_right h

theorem walk_linked (hj : j ≤ 2 * last n d) : Linked (fold n ∘ F) y (e.walk n j) := by
  induction j with
  | zero => rw [e.walk_zero]; exact .refl _
  | succ j ih =>
    refine .trans _ _ _ (ih (by omega)) ?_
    rcases e.walk_step hj with h | h
    · exact .rel _ _ h
    · exact .symm _ _ (.rel _ _ h)

end Traversal

theorem linked_expand (n : ℕ) (h : Linked F x y) : Linked (fold n ∘ F) x y := by
  induction h with
  | rel x y h =>
    obtain ⟨_, _, ⟨e⟩⟩ := h
    have he := e.walk_linked (n := n) le_rfl
    rw [e.walk_end] at he
    exact .symm _ _ he
  | refl => exact .refl _
  | symm _ _ _ ih => exact .symm _ _ ih
  | trans _ _ _ _ _ ih ih' => exact .trans _ _ _ ih ih'

theorem Reach.expand (n : ℕ) (hx : Reach F x) : Reach (fold n ∘ F) x := linked_expand _ hx

theorem Traversal.walk_reach (e : Traversal F x y d t) (hx : Reach F x)
    (hj : j ≤ 2 * last n d) : Reach (fold n ∘ F) (e.walk n j) :=
  ((hx.step e.edge).expand _).linked (e.walk_linked hj)

end TopologyByExample.Hoehn
