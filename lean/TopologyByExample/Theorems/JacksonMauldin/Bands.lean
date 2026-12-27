/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith

/-!
# A descending sequence of bands and gaps

Inside any nondegenerate closed interval, alternate closed bands and
gaps. The height of each new piece is half the previous one, and the
pieces accumulate at the lower endpoint. Reserve a separate vertical
strip of the unit square for each depth of a tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

/-- A nondegenerate closed interval with its two endpoints named. -/
structure Band where
  /-- Its lower endpoint. -/
  lo : ℝ
  /-- Its upper endpoint. -/
  hi : ℝ
  /-- The interval has positive length. -/
  lt : lo < hi

/-- A sequence decreasing geometrically from one. -/
def scale (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

theorem scale_pos (n : ℕ) : 0 < scale n := pow_pos (by norm_num) n

theorem scale_anti : StrictAnti scale := by
  apply strictAnti_nat_of_succ_lt
  intro n
  unfold scale
  rw [pow_succ]
  have hp := scale_pos n
  unfold scale at hp
  linarith

theorem scale_zero : Tendsto scale atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

/-- The left edge of the strip used for the `n`-th level of the tree. -/
def edge (n : ℕ) := 1 - scale n

@[simp] theorem edge_zero : edge 0 = 0 := by simp [edge, scale]

theorem edge_mono : StrictMono edge :=
  fun _ _ h ↦ sub_lt_sub_left (scale_anti h) _

theorem edge_nonneg (n : ℕ) : 0 ≤ edge n :=
  edge_zero ▸ edge_mono.monotone (Nat.zero_le n)

theorem edge_lt (n : ℕ) : edge n < 1 := sub_lt_self _ (scale_pos n)

theorem edge_limit : Tendsto edge atTop (𝓝 1) := by
  simpa only [sub_zero] using! scale_zero.const_sub (1 : ℝ)

namespace Band

/-- The closed interval itself. -/
def closed (D : Band) := Icc D.lo D.hi

/-- The open interval between the endpoints. -/
def inside (D : Band) := Ioo D.lo D.hi

/-- The original vertical interval. -/
def unit : Band := ⟨0, 1, zero_lt_one⟩

variable (D : Band)

/-- Successive dyadic subdivisions from the top. -/
def mark (n : ℕ) := D.lo + scale n * (D.hi - D.lo)

@[simp] theorem mark_zero : D.mark 0 = D.hi := by simp [mark, scale]

theorem mark_anti : StrictAnti D.mark :=
  fun _ _ h ↦ add_lt_add_right (mul_lt_mul_of_pos_right (scale_anti h) (sub_pos.mpr D.lt)) _

theorem lo_lt_mark (n : ℕ) : D.lo < D.mark n :=
  lt_add_of_pos_right _ (mul_pos (scale_pos n) (sub_pos.mpr D.lt))

theorem mark_limit : Tendsto D.mark atTop (𝓝 D.lo) := by
  simpa only [zero_mul, add_zero] using! (scale_zero.mul_const (D.hi - D.lo)).const_add D.lo

/-- A solid band. -/
def solid (i : ℕ) : Band :=
  ⟨D.mark (2 * i + 1), D.mark (2 * i), D.mark_anti (by omega)⟩

/-- The gap between a band and its successor. -/
def child (i : ℕ) : Band :=
  ⟨D.mark (2 * (i + 1)), D.mark (2 * i + 1), D.mark_anti (by omega)⟩

theorem solid_closed (i : ℕ) : (D.solid i).closed ⊆ D.closed := by
  intro y hy
  exact ⟨(D.lo_lt_mark _).le.trans hy.1,
    hy.2.trans ((D.mark_anti.antitone (Nat.zero_le _)).trans_eq D.mark_zero)⟩

theorem child_inside (i : ℕ) : (D.child i).closed ⊆ D.inside := by
  intro y hy
  exact ⟨(D.lo_lt_mark _).trans_le hy.1,
    hy.2.trans_lt ((D.mark_anti (by omega)).trans_eq D.mark_zero)⟩

theorem inside_closed : D.inside ⊆ D.closed := Ioo_subset_Icc_self

theorem solid_limit : Tendsto (fun i ↦ (D.solid i).hi) atTop (𝓝 D.lo) :=
  D.mark_limit.comp (tendsto_atTop_mono (f := id)
    (g := fun i : ℕ ↦ 2 * i) (by intro n; simp; omega) tendsto_id)

end Band

end TopologyByExample.JacksonMauldin
