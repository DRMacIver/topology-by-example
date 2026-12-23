/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanTrace
import Mathlib.Tactic.Linarith

/-!
# Finite reconstruction of the input

One strict cut kills the dependence on the tail throughout an open neighbourhood.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

variable {δ : ℝ}

/-- Reconstruct the residual with a finite lookahead. -/
def back (δ : ℝ) (b : Weight) (y : ℕ → ℝ) : ℕ → ℕ → ℝ
  | 0, i => y i
  | k + 1, i => y i + window δ b y (i + 1) (back δ b y k (i + 1))

/-- The backward equations with prescribed output. -/
def Sol (δ : ℝ) (b : Weight) (y r : ℕ → ℝ) : Prop :=
  ∀ i, r i = y i + window δ b y (i + 1) (r (i + 1))

theorem cutoff (hd : 0 < δ) (y : Null) : ∃ l, |y.val (l + 1)| < δ := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp y.property δ hd)
  exact ⟨n, by simpa only [Real.dist_eq, sub_zero] using hn (n + 1) (Nat.le_succ n)⟩

theorem back_sol (hd : 0 < δ) (b : Weight) (y : ℕ → ℝ) {l : ℕ} (hl : |y (l + 1)| < δ) :
    Sol δ b y (back δ b y (l + 1)) := by
  have stable (k i : ℕ) (hi : l + 1 ≤ i + k) : back δ b y k i = back δ b y (k + 1) i := by
    induction k generalizing i with
    | zero =>
      rw [back, back, window_stops hd b y hl (by omega), add_zero]
    | succ k ih =>
      change y i + window δ b y (i + 1) (back δ b y k (i + 1)) =
        y i + window δ b y (i + 1) (back δ b y (k + 1) (i + 1))
      rw [ih (i + 1) (by omega)]
  intro i
  exact stable (l + 1) i (by omega)

theorem Sol.eq_back {b : Weight} {y r : ℕ → ℝ} (h : Sol δ b y r) (hd : 0 < δ)
    {l : ℕ} (hl : |y (l + 1)| < δ) (k i : ℕ) (hi : l + 1 ≤ i + k) : r i = back δ b y k i := by
  induction k generalizing i with
  | zero =>
    rw [h i, window_stops hd b y hl (by omega), add_zero, back]
  | succ k ih =>
    rw [h i, back, ih (i + 1) (by omega)]

/-- Reconstruct the residual by cutting the recursion at a small coordinate. -/
def rev (δ : ℝ) (b : Weight) (y : Null) : ℕ → ℝ :=
  if hd : 0 < δ then back δ b y.val ((cutoff hd y).choose + 1) else y.val

theorem rev_sol (hd : 0 < δ) (b : Weight) (y : Null) : Sol δ b y.val (rev δ b y) := by
  rw [rev, dite_eq_left hd]
  exact back_sol hd b y.val (cutoff hd y).choose_spec

theorem Sol.unique {b : Weight} {y : Null} {r : ℕ → ℝ} (h : Sol δ b y.val r)
    (hd : 0 < δ) : rev δ b y = r := by
  obtain ⟨l, hl⟩ := cutoff hd y
  funext i
  exact ((rev_sol hd b y).eq_back hd hl (l + 1) i (by omega)).trans
    (h.eq_back hd hl (l + 1) i (by omega)).symm

theorem continuous_rev (hd : 0 < δ) (i : ℕ) :
    Continuous (fun z : Weight × Null ↦ rev δ z.1 z.2 i) := by
  have hy : Continuous (fun z : Weight × Null ↦ z.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  have finite (k j : ℕ) : Continuous (fun z : Weight × Null ↦ back δ z.1 z.2.val k j) := by
    induction k generalizing j with
    | zero => exact (continuous_apply j).comp hy
    | succ k ih =>
      exact ((continuous_apply j).comp hy).add (continuous_window hd continuous_fst hy
        (ih (j + 1)) (j + 1))
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  obtain ⟨l, hl⟩ := cutoff hd z.2
  refine (finite (l + 1) i).continuousAt.congr_of_eventuallyEq ?_
  filter_upwards [(isOpen_lt (((continuous_apply (l + 1)).comp hy).abs)
    (continuous_const (y := δ))).mem_nhds (x := z) hl] with w hw
  exact (rev_sol hd w.1 w.2).eq_back hd (l := l) hw (l + 1) i (by omega)

/-- Recover the input as the difference between successive states after damping. -/
def recover (δ : ℝ) (b : Weight) (y : Null) (i : ℕ) : ℝ :=
  rev δ b y (i + 1) - damp δ (window δ b y.val i (rev δ b y i))

theorem recover_trace (hd : 0 < δ) (b : Weight) (y : Null) :
    Trace δ b (recover δ b y) y.val (rev δ b y) :=
  ⟨fun _ ↦ (add_sub_cancel ..).symm, rev_sol hd b y⟩

theorem recover_tends (hd : 0 < δ) (b : Weight) (y : Null) :
    Tendsto (recover δ b y) atTop (𝓝 0) := by
  obtain ⟨l, hl⟩ := cutoff hd y
  apply (y.property.comp (tendsto_add_atTop_nat 1)).congr'
  filter_upwards [eventually_ge_atTop (l + 2)] with i hi
  change y.val (i + 1) = _
  rw [recover, window_stops hd b y.val hl hi, rev_sol hd b y (i + 1),
    window_stops hd b y.val hl (by omega)]
  simp [damp, hd.le]

theorem continuous_recover (hd : 0 < δ) :
    Continuous (fun z : Weight × Null ↦ recover δ z.1 z.2) := by
  apply continuous_pi
  intro i
  exact (continuous_rev hd (i + 1)).sub ((continuous_damp δ).comp (continuous_window hd
    continuous_fst (continuous_subtypeVal.comp continuous_snd) (continuous_rev hd i) i))

end TopologyByExample.OpenProblems.Solutions.Carry
