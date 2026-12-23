/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanDynamics
public import TopologyByExample.OpenProblems.Resolved.FanRoot
import Mathlib.Tactic.Linarith

/-!
# Successive projections and the state equations

Each output coordinate restricts the next projection. If the output is small
at a positive index the projection becomes identically zero from that step on.
This gives a finite stopping rule for the inverse in pointwise topology.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Carry

variable {δ : ℝ}

/-- Threshold for cutting off the recursion, zero at the initial step. -/
def floorAt (δ : ℝ) : ℕ → ℝ
  | 0 => 0
  | _ + 1 => δ

/-- The first constraint uses the row weight, later ones use the fixed scale. -/
def scaleAt (δ : ℝ) (b : Weight) : ℕ → ℝ
  | 0 => b.val
  | _ + 1 => δ

theorem floor_nn (hd : 0 < δ) (i : ℕ) : 0 ≤ floorAt δ i := by
  cases i
  · exact le_rfl
  · exact hd.le

theorem scale_pos (hd : 0 < δ) (b : Weight) (i : ℕ) : 0 < scaleAt δ b i := by
  cases i
  · exact b.property.1
  · exact hd

theorem continuous_scale {X : Type*} [TopologicalSpace X] {b : X → Weight}
    (hb : Continuous b) (i : ℕ) : Continuous (fun x ↦ scaleAt δ (b x) i) := by
  cases i
  · exact continuous_subtypeVal.comp hb
  · exact continuous_const

/-- Projection onto the intersection of the intervals specified by the first i outputs. -/
def window (δ : ℝ) (b : Weight) (y : ℕ → ℝ) : ℕ → ℝ → ℝ
  | 0, z => z
  | i + 1, z => cap (floorAt δ i) (scaleAt δ b i) (y i) (window δ b y i z)

theorem continuous_window {X : Type*} [TopologicalSpace X] (hd : 0 < δ)
    {b : X → Weight} {y : X → ℕ → ℝ} {z : X → ℝ} (hb : Continuous b)
    (hy : Continuous y) (hz : Continuous z) (i : ℕ) :
    Continuous (fun x ↦ window δ (b x) (y x) i (z x)) := by
  induction i with
  | zero => exact hz
  | succ i ih =>
    exact continuous_cap continuous_const (continuous_scale hb i)
      ((continuous_apply i).comp hy) ih (fun _ ↦ floor_nn hd i) (fun _ ↦ scale_pos hd _ i)

variable (hd : 0 < δ) (b : Weight) (y : ℕ → ℝ)
include hd

theorem window_mem (i : ℕ) (z : ℝ) : window δ b y i z ∈ uIcc 0 z := by
  induction i with
  | zero => exact right_mem_uIcc
  | succ i ih =>
    exact uIcc_subset_uIcc_left ih (cap_mem (floor_nn hd i) (scale_pos hd b i) (y i) _)

theorem window_dist (i : ℕ) (z w : ℝ) :
    |window δ b y i z - window δ b y i w| ≤ |z - w| := by
  induction i with
  | zero => exact le_rfl
  | succ i ih =>
    exact (cap_dist (floor_nn hd i) (scale_pos hd b i) (y i) _ _).trans ih

theorem window_fix (i : ℕ) (z : ℝ) {v : ℝ} (hv : v ∈ uIcc 0 (window δ b y i z)) :
    window δ b y i v = v := by
  induction i with
  | zero => rfl
  | succ i ih =>
    have hm : window δ b y (i+1) z ∈ uIcc 0 (window δ b y i z) :=
      cap_mem (floor_nn hd i) (scale_pos hd b i) (y i) _
    rw [window, ih (uIcc_subset_uIcc_left hm hv)]
    exact cap_sandwich (floor_nn hd i) (scale_pos hd b i) (y i) _ hv

theorem window_stops {l : ℕ} (hl : |y (l + 1)| < δ) {i : ℕ} (hi : l + 2 ≤ i) (z : ℝ) :
    window δ b y i z = 0 := by
  induction i, hi using Nat.le_induction with
  | base => exact cap_small hd.le hd hl.le _
  | succ i _ ih =>
    rw [window, ih, cap_zero (floor_nn hd i) (scale_pos hd b i)]

omit hd in
theorem abs_of_between {v z : ℝ} (hv : v ∈ uIcc 0 z) : |v| ≤ |z| := by
  rw [mem_uIcc] at hv
  rcases hv with ⟨h, k⟩ | ⟨h, k⟩
  · simpa only [abs_of_nonneg h, abs_of_nonneg (h.trans k)] using k
  · rw [abs_of_nonpos k, abs_of_nonpos (h.trans k)]
    exact neg_le_neg h


theorem window_mono (i : ℕ) : Monotone (window δ b y i) := by
  induction i with
  | zero => exact monotone_id
  | succ i ih => exact (cap_mono_input (scale_pos hd b i) _ _).comp ih

end TopologyByExample.OpenProblems.Solutions.Carry
