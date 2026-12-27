/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Stream

/-!
# Averaging past a fixed prefix

For finite cylinders, replacing the tail by its average preserves the global
average. Multipliers determined by the prefix can be taken outside.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

noncomputable section

/-- Replace the tail of `v`, starting at index `n`, by `w`. -/
def join : ℕ → Stream → Stream → Stream
  | 0, _, w => w
  | n + 1, v, w => push (v 0) (join n (fun i ↦ v (i + 1)) w)

theorem join_lt {i n : ℕ} (hi : i < n) (v w : Stream) : join n v w i = v i := by
  induction n generalizing v i with
  | zero => exact (Nat.not_lt_zero _ hi).elim
  | succ n ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih (Nat.lt_of_succ_lt_succ hi) _

theorem join_same (n : ℕ) (v w : Stream) : join n v w n = w 0 := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih => exact ih _

theorem join_prefix (n : ℕ) (w : Stream) : Prefix n (fun v ↦ join n v w) := by
  induction n with
  | zero => exact fun _ _ _ ↦ rfl
  | succ n ih =>
    intro v u h
    change join (n + 1) v w = join (n + 1) u w
    rw [join, join, h 0 (Nat.zero_lt_succ n)]
    exact congrArg _ (ih _ _ fun i hi ↦ h _ (Nat.succ_lt_succ hi))

/-- Average a function over its vertical tail. -/
def proj (n : ℕ) (f : Stream → ℝ) (v : Stream) : ℝ := avg fun w ↦ f (join n v w)

theorem proj_prefix (n : ℕ) (f : Stream → ℝ) : Prefix n (proj n f) := by
  intro v w h
  exact avg.congr fun u ↦ congrArg f (join_prefix n u v w h)

theorem proj_eval {n : ℕ} {f : Stream → ℝ} (hf : Prefix n f) : proj n f = f := by
  funext v
  exact (avg.congr (g := fun _ ↦ f v) fun w ↦ hf _ v fun _ hi ↦ join_lt hi v w).trans
    (avg.const _)

theorem proj_bounds {f : Stream → ℝ} {a b : ℝ} (hf : ∀ v, f v ∈ Icc a b)
    (n : ℕ) (v : Stream) : proj n f v ∈ Icc a b :=
  avg.bounds _ a b fun _ ↦ hf _

theorem proj_mul {n : ℕ} {g : Stream → ℝ} (hg : Prefix n g) (f : Stream → ℝ) (v : Stream) :
    proj n (fun w ↦ g w * f w) v = g v * proj n f v := by
  unfold proj
  rw [← avg.scale]
  exact avg.congr fun w ↦ congrArg (· * f _) (hg _ v fun _ hi ↦ join_lt hi v w)

theorem proj_sub (n : ℕ) (f g : Stream → ℝ) (v : Stream) :
    proj n (fun w ↦ f w - g w) v = proj n f v - proj n g v := avg.sub _ _

theorem avg_proj {m : ℕ} {f : Stream → ℝ} (hf : Prefix m f) (n : ℕ) :
    avg (proj n f) = avg f := by
  induction n generalizing m f with
  | zero => exact avg.const (avg f)
  | succ n ih =>
    have h := hf.mono (Nat.le_succ m)
    rw [avg_push (proj_prefix _ _), avg_push h]
    exact seedMean.congr fun s ↦ ih (h.tail s)

theorem avg_mul_proj {n m : ℕ} {f g : Stream → ℝ} (hf : Prefix m f) (hg : Prefix n g) :
    avg (fun v ↦ g v * proj n f v) = avg (fun v ↦ g v * f v) := by
  have h := (hg.mono (le_max_left n m)).map₂ (hf.mono (le_max_right n m)) (· * ·)
  rw [← avg_proj h n]
  exact avg.congr fun v ↦ (proj_mul hg f v).symm

end
end TopologyByExample.InjectiveGroup
