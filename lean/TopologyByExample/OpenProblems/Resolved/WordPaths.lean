/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Algebra.BigOperators.Group.List.Basic
public import TopologyByExample.OpenProblems.Resolved.CyclicWords
import Mathlib.Tactic

/-!
# The path of a word

A word of real numbers defines a piecewise linear path, which has the slope of the `n`-th letter
between `n` and `n + 1`. We compute the paths of compositions and inverses of words.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.CyclicWords

/-- The path whose slopes are the letters of the word. -/
@[expose] public noncomputable def path : List ℝ → ℝ → ℝ
  | [], _ => 0
  | x :: w, t => x * max 0 (min 1 t) + path w (t - 1)

@[fun_prop]
public theorem continuous_path (w : List ℝ) : Continuous (path w) := by
  induction w with
  | nil => exact continuous_const
  | cons x w ih =>
    change Continuous fun t ↦ x * max 0 (min 1 t) + path w (t - 1)
    fun_prop

public theorem path_of_nonpos (w : List ℝ) {t : ℝ} (ht : t ≤ 0) : path w t = 0 := by
  induction w generalizing t with
  | nil => rfl
  | cons x w ih =>
    rw [path, ih (by linarith), min_eq_right (by linarith), max_eq_left ht, mul_zero, add_zero]

public theorem path_of_ge (w : List ℝ) {t : ℝ} (ht : w.length ≤ t) : path w t = w.sum := by
  induction w generalizing t with
  | nil => rfl
  | cons x w ih =>
    rw [List.length_cons, Nat.cast_succ] at ht
    have h : (0 : ℝ) ≤ w.length := w.length.cast_nonneg
    rw [path, ih (by linarith), min_eq_left (by linarith), max_eq_right zero_le_one, mul_one,
      List.sum_cons]

public theorem path_append (v w : List ℝ) (t : ℝ) :
    path (v ++ w) t = path v t + path w (t - v.length) := by
  induction v generalizing t with
  | nil => simp [path]
  | cons x v ih =>
    rw [List.cons_append, path, path, ih, List.length_cons, Nat.cast_succ, add_assoc,
      sub_sub t 1, add_comm 1 (v.length : ℝ)]

public theorem length_inv (w : List ℝ) : (inv w).length = w.length := by simp [inv]

public theorem sum_inv (w : List ℝ) : (inv w).sum = -w.sum := by
  induction w with
  | nil => simp [inv]
  | cons x w ih =>
    have h : inv (x :: w) = inv w ++ [-x] := by simp [inv]
    rw [h, List.sum_append, ih]
    simp

public theorem path_inv (w : List ℝ) (t : ℝ) :
    path (inv w) t = path w (w.length - t) - w.sum := by
  induction w generalizing t with
  | nil => simp [inv, path]
  | cons x w ih =>
    have h : inv (x :: w) = inv w ++ [-x] := by simp [inv]
    rw [h, path_append, ih, length_inv, List.length_cons, Nat.cast_succ, path, path, path,
      List.sum_cons, show (w.length : ℝ) + 1 - t - 1 = w.length - t by ring]
    have h1 : max 0 (min 1 ((w.length : ℝ) + 1 - t)) = 1 - max 0 (min 1 (t - w.length)) := by
      rcases le_total 0 (t - w.length) with h2 | h2
      · rcases le_total 1 (t - w.length) with h3 | h3
        · rw [min_eq_left h3, min_eq_right (by linarith), max_eq_left (by linarith),
            max_eq_right zero_le_one, sub_self]
        · rw [min_eq_right h3, min_eq_right (by linarith), max_eq_right (by linarith),
            max_eq_right h2]
          ring
      · rw [min_eq_left (by linarith), min_eq_right (by linarith), max_eq_left h2,
          max_eq_right zero_le_one, sub_zero]
    rw [h1]
    ring

public theorem path_replicate (n : ℕ) (x : ℝ) {t : ℝ} (h0 : 0 ≤ t) (hn : t ≤ n) :
    path (List.replicate n x) t = x * t := by
  induction n generalizing t with
  | zero =>
    rw [Nat.cast_zero] at hn
    rw [le_antisymm hn h0, mul_zero]
    rfl
  | succ n ih =>
    rw [List.replicate_succ, path]
    rw [Nat.cast_succ] at hn
    rcases le_total t 1 with h | h
    · rw [min_eq_right h, max_eq_right h0, path_of_nonpos _ (by linarith), add_zero]
    · rw [min_eq_left h, max_eq_right zero_le_one, ih (by linarith) (by linarith)]
      ring

/-- Paths with small slopes are Lipschitz. -/
public theorem abs_path_sub_le {w : List ℝ} (hw : ∀ x ∈ w, |x| ≤ 1) {s t : ℝ} (hst : s ≤ t) :
    |path w t - path w s| ≤ t - s := by
  -- the letters move one after the other
  suffices h : |path w t - path w s| ≤ max 0 t - max 0 s by
    refine h.trans ?_
    rcases le_total 0 s with h1 | h1
    · rw [max_eq_right h1, max_eq_right (h1.trans hst)]
    · rw [max_eq_left h1]
      rcases le_total 0 t with h2 | h2
      · rw [max_eq_right h2]; linarith
      · rw [max_eq_left h2]; linarith
  induction w generalizing s t with
  | nil =>
    rw [path, path, sub_self, abs_zero, sub_nonneg]
    exact max_le_max le_rfl hst
  | cons x w ih =>
    have h1 := ih (fun y hy ↦ hw y (List.mem_cons_of_mem _ hy)) (s := s - 1) (t := t - 1)
      (by linarith)
    have h2 := hw x List.mem_cons_self
    have h3 : 0 ≤ max 0 (min 1 t) - max 0 (min 1 s) :=
      sub_nonneg.2 (max_le_max le_rfl (min_le_min le_rfl hst))
    have h4 : ∀ r : ℝ, max 0 (min 1 r) + max 0 (r - 1) = max 0 r := fun r ↦ by
      rcases le_total r 1 with h | h
      · rw [min_eq_right h, max_eq_left (by linarith : r - 1 ≤ 0), add_zero]
      · rw [min_eq_left h, max_eq_right zero_le_one, max_eq_right (by linarith : 0 ≤ r - 1),
          max_eq_right (by linarith : 0 ≤ r)]
        ring
    rw [path, path]
    calc |x * max 0 (min 1 t) + path w (t - 1) - (x * max 0 (min 1 s) + path w (s - 1))|
        = |x * (max 0 (min 1 t) - max 0 (min 1 s)) + (path w (t - 1) - path w (s - 1))| := by
          congr 1
          ring
      _ ≤ |x * (max 0 (min 1 t) - max 0 (min 1 s))| + |path w (t - 1) - path w (s - 1)| :=
          abs_add_le _ _
      _ ≤ 1 * (max 0 (min 1 t) - max 0 (min 1 s)) + (max 0 (t - 1) - max 0 (s - 1)) := by
          refine add_le_add ?_ h1
          rw [abs_mul, abs_of_nonneg h3]
          exact mul_le_mul_of_nonneg_right h2 h3
      _ = max 0 t - max 0 s := by linarith [h4 t, h4 s]

end TopologyByExample.OpenProblems.Resolved.CyclicWords
