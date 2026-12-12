/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2

public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Shells

/-!
# TBE-OP-0768. The square grid and its shell estimate

At scale k place k² small balls above a k by k grid. Round a finer centre
to the nearest coarse grid location. Horizontal separation controls all
nonzero shells, while vertical separation controls the remaining cell.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Finset Metric
open scoped ENNReal

/-- The mesh also gives the height of each centre above the horizontal plane. -/
def mesh (n : ℕ) : ℝ := 1 / (4 * size n)

/-- The two metric estimates that the coordinate map must satisfy. -/
structure Coordinates (E : Type) [NormedAddCommGroup E] where
  /-- Interpret a coordinate triple in the ambient space. -/
  place : (Fin 3 → ℝ) → E
  bound (x : Fin 3 → ℝ) : (∀ j, |x j| ≤ 1 / 4) → dist (place x) 0 ≤ 3 / 4
  sep (x y : Fin 3 → ℝ) (j : Fin 3) : dist (x j) (y j) ≤ dist (place x) (place y)

variable {E : Type} [NormedAddCommGroup E] (c : Coordinates E)

/-- Coordinates in a square mesh, raised above the first two coordinate axes. -/
def loc (n : ℕ) (i : Cell n) : Fin 3 → ℝ :=
  ![(i.1.val : ℝ) * mesh n, (i.2.val : ℝ) * mesh n, mesh n]

/-- Centres of the balls in the nth layer. -/
abbrev center (n : ℕ) (i : Cell n) : E := c.place (loc n i)

private theorem mesh_pos (n : ℕ) : 0 < mesh n := by
  have := size_pos n
  unfold mesh
  positivity

private theorem length_mesh (n : ℕ) : (size n : ℝ) * mesh n = 1 / 4 := by
  have := size_pos n
  unfold mesh
  field_simp

private theorem mesh_le (n : ℕ) : mesh n ≤ 1 / 4 := by
  have h : (1 : ℝ) ≤ size n := by exact_mod_cast size_pos n
  nlinarith [length_mesh n, mesh_pos n]

private theorem rad_le (n : ℕ) : rad n ≤ mesh n / 16 := by
  have h : (1 : ℝ) ≤ size n := by exact_mod_cast size_pos n
  have hp : (0 : ℝ) < size n := by linarith
  unfold rad budget mesh
  field_simp
  linarith

private theorem mesh_half {n m : ℕ} (h : n < m) : mesh m ≤ mesh n / 2 := by
  have hsize : size n * 2 ≤ size m := by
    unfold size
    rw [← Nat.pow_succ]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have hs : (size n : ℝ) * 2 ≤ size m := by exact_mod_cast hsize
  have := size_pos n
  have := size_pos m
  unfold mesh
  field_simp
  linarith

private theorem mesh_anti {n m : ℕ} (h : n ≤ m) : mesh m ≤ mesh n := by
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  · linarith [mesh_half h, mesh_pos n]

private theorem horiz_bound {n : ℕ} (i : Fin (size n)) :
    (i.val : ℝ) * mesh n ≤ 1 / 4 :=
  (mul_le_mul_of_nonneg_right (by exact_mod_cast i.isLt.le) (mesh_pos n).le).trans_eq
    (length_mesh n)

/-- Each closed ball lies in the ambient unit ball. -/
theorem tile_subset (n : ℕ) (i : Cell n) : tile (center c n) i ⊆ body := by
  have hc : dist (center c n i) 0 ≤ 3 / 4 := by
    apply c.bound
    intro j
    have hp := mesh_pos n
    fin_cases j
    · exact (abs_of_nonneg (by change 0 ≤ (_ : ℝ) * mesh n; positivity)).le.trans (horiz_bound i.1)
    · exact (abs_of_nonneg (by change 0 ≤ (_ : ℝ) * mesh n; positivity)).le.trans (horiz_bound i.2)
    · exact (abs_of_pos hp).le.trans (mesh_le n)
  intro x hx
  rw [body, mem_closedBall]
  exact (dist_triangle x (center c n i) 0).trans
    (by linarith [rad_le n, mesh_le n, show dist x (center c n i) ≤ rad n from hx])

private theorem gap_cast (a b : ℕ) : (gap a b : ℝ) = |(a : ℝ) - b| := by
  rcases le_total a b with h | h
  · rw [gap, max_eq_right (by omega), Nat.cast_sub h, abs_sub_comm, abs_of_nonneg]
    exact sub_nonneg.mpr (by exact_mod_cast h)
  · rw [gap, max_eq_left (by omega), Nat.cast_sub h, abs_of_nonneg]
    exact sub_nonneg.mpr (by exact_mod_cast h)

private theorem axis_bound (n : ℕ) (i a : ℕ) (y : ℝ)
    (hy : |y - a * mesh n| ≤ mesh n / 2) :
    (gap i a : ℝ) * mesh n - mesh n / 2 ≤ |(i : ℝ) * mesh n - y| := by
  have h := abs_sub_le ((i : ℝ) * mesh n) y ((a : ℝ) * mesh n)
  rw [← sub_mul, abs_mul, abs_of_pos (mesh_pos n), ← gap_cast] at h
  linarith

private theorem horiz_separation {n : ℕ} (i : Cell n) (y : Fin 3 → ℝ) {a b : ℕ}
    (ha : |y 0 - a * mesh n| ≤ mesh n / 2) (hb : |y 1 - b * mesh n| ≤ mesh n / 2) :
    (shell a b i : ℝ) * mesh n - mesh n / 2 ≤ dist (center c n i) (c.place y) := by
  unfold shell
  rcases le_total (gap i.1.val a) (gap i.2.val b) with h | h
  · rw [max_eq_right h]
    exact (axis_bound n i.2.val b (y 1) hb).trans
      (by rw [← Real.dist_eq]; exact c.sep (loc n i) y 1)
  · rw [max_eq_left h]
    exact (axis_bound n i.1.val a (y 0) ha).trans
      (by rw [← Real.dist_eq]; exact c.sep (loc n i) y 0)

private theorem same_shell_pos {n : ℕ} {i j : Cell n} (h : i ≠ j) :
    0 < shell j.1.val j.2.val i := by
  apply Nat.pos_of_ne_zero
  intro heq
  have h₀ := (shell_eq_zero_iff _).mp heq
  exact h (Prod.ext (Fin.ext h₀.1) (Fin.ext h₀.2))

private theorem center_zero (n : ℕ) (j : Cell n) :
    |loc n j 0 - j.1.val * mesh n| ≤ mesh n / 2 ∧
    |loc n j 1 - j.2.val * mesh n| ≤ mesh n / 2 := by
  have h := mesh_pos n
  have hh : 0 ≤ mesh n / 2 := by positivity
  simp [loc, hh]

/-- Different enlarged balls at one level are still disjoint. -/
theorem enlarged_disjoint (n : ℕ) :
    Pairwise (Function.onFun Disjoint (enlarged (center c n))) := by
  intro i j hij
  obtain ⟨ha, hb⟩ := center_zero n j
  have hs := horiz_separation c i _ ha hb
  have hq : (1 : ℝ) ≤ shell j.1.val j.2.val i := by exact_mod_cast same_shell_pos hij
  apply ball_disjoint_ball
  nlinarith [rad_le n, mesh_pos n]

private theorem rounded {n m : ℕ} (i : Fin (size m)) :
    ∃ a : ℕ, a ≤ size n ∧ |(i.val : ℝ) * mesh m - a * mesh n| ≤ mesh n / 2 := by
  let x := ((i.val : ℝ) * mesh m) / mesh n
  have hp := mesh_pos n
  have hx : 0 ≤ x := by
    have := mesh_pos m
    unfold x
    positivity
  have hle : x ≤ size n := (div_le_iff₀ hp).mpr
    ((horiz_bound i).trans_eq (length_mesh n).symm)
  let a := ⌊x + 1 / 2⌋₊
  have ha : (a : ℝ) ≤ x + 1 / 2 := Nat.floor_le (by positivity)
  have hb : x + 1 / 2 < (a : ℝ) + 1 := Nat.lt_floor_add_one _
  have hc : a < size n + 1 := by
    have h : (a : ℝ) < size n + 1 := by linarith
    exact_mod_cast h
  refine ⟨a, Nat.le_of_lt_succ hc, abs_le.mpr ?_⟩
  have hd : (i.val : ℝ) * mesh m = x * mesh n := (div_mul_cancel₀ _ hp.ne').symm
  rw [hd]
  constructor <;> nlinarith

private theorem choose_location {n m : ℕ} (hnm : n ≤ m) (j : Cell m) :
    ∃ a b : ℕ, a ≤ size n ∧ b ≤ size n ∧
      |loc m j 0 - a * mesh n| ≤ mesh n / 2 ∧
      |loc m j 1 - b * mesh n| ≤ mesh n / 2 ∧
      ∀ i : Cell n, (∀ h : n = m, cast (congrArg Cell h) i ≠ j) →
        shell a b i = 0 → n < m := by
  rcases hnm.eq_or_lt with rfl | hnm
  · obtain ⟨ha, hb⟩ := center_zero n j
    exact ⟨j.1.val, j.2.val, j.1.isLt.le, j.2.isLt.le, ha, hb,
      fun _ h he => ((same_shell_pos (h rfl)).ne' he).elim⟩
  obtain ⟨a, ha, ha'⟩ := rounded (n := n) j.1
  obtain ⟨b, hb, hb'⟩ := rounded (n := n) j.2
  exact ⟨a, b, ha, hb, ha', hb', fun _ _ _ => hnm⟩

private theorem vertical_separation {n m : ℕ} (hnm : n < m) (i : Cell n) (j : Cell m) :
    mesh n / 2 ≤ dist (center c n i) (center c m j) := by
  apply le_trans _ (c.sep (loc n i) (loc m j) 2)
  rw [Real.dist_eq]
  change mesh n / 2 ≤ |mesh n - mesh m|
  exact le_trans (by linarith [mesh_half hnm]) (le_abs_self _)

private theorem distance_lower {n m : ℕ} (hnm : n ≤ m) (i : Cell n) (j : Cell m)
    (a b : ℕ) (ha : |loc m j 0 - a * mesh n| ≤ mesh n / 2)
    (hb : |loc m j 1 - b * mesh n| ≤ mesh n / 2)
    (hzero : shell a b i = 0 → n < m)
    (x : E) (hx : x ∈ tile (center c n) i) (y : E) (hy : y ∈ tile (center c m) j) :
    ((max 1 (shell a b i) : ℕ) : ℝ) * mesh n / 4 ≤ dist x y := by
  have ht := dist_triangle4 (center c n i) x y (center c m j)
  rw [dist_comm _ x] at ht
  change dist x (center c n i) ≤ rad n at hx
  change dist y (center c m j) ≤ rad m at hy
  have hr : rad m ≤ mesh n / 16 := (rad_le m).trans (by linarith [mesh_anti hnm])
  have hp := mesh_pos n
  by_cases h : shell a b i = 0
  · rw [h, max_eq_left (by decide), Nat.cast_one]
    linarith [vertical_separation c (hzero h) i j, rad_le n]
  · have hq := Nat.pos_of_ne_zero h
    rw [max_eq_right hq]
    have hg : (1 : ℝ) ≤ shell a b i := by exact_mod_cast hq
    nlinarith [horiz_separation c i _ ha hb, rad_le n]

private theorem kernel_bound {n q : ℕ} {x y : E}
    (h : ((max 1 q : ℕ) : ℝ) * mesh n / 4 ≤ dist x y) :
    (edist x y)⁻¹ ≤ ENNReal.ofReal (shellWeight (size n) q) := by
  have hs := size_pos n
  have hq : 0 < max 1 q := by omega
  have hp := mesh_pos n
  have he : shellWeight (size n) q = (((max 1 q : ℕ) : ℝ) * mesh n / 4)⁻¹ := by
    unfold shellWeight mesh
    split
    next hz =>
      rw [hz, max_eq_left (by decide), Nat.cast_one]
      field_simp
      norm_num
    next hz =>
      have hq' := Nat.pos_of_ne_zero hz
      rw [max_eq_right hq']
      field_simp
      norm_num
  rw [he, edist_dist, ENNReal.ofReal_inv_of_pos (by positivity), ENNReal.inv_le_inv]
  exact ENNReal.ofReal_le_ofReal h

/-- For a fixed fine cell, all interactions with the coarse level except an identical
cell admit uniform bounds summing to at most 1000 times the number of coarse cells. -/
theorem grid_bound {n m : ℕ} (hnm : n ≤ m) (j : Cell m) :
    ∃ b : Cell n → ℝ, (∀ i, 0 ≤ b i) ∧ (∑ i, b i) ≤ 1000 * (size n : ℝ)^2 ∧
      ∀ i, (∀ h : n = m, cast (congrArg Cell h) i ≠ j) →
        ∀ x ∈ tile (center c n) i, ∀ y ∈ tile (center c m) j,
          (edist x y)⁻¹ ≤ ENNReal.ofReal (b i) := by
  obtain ⟨a, b, ha, hb, ha', hb', hz⟩ := choose_location hnm j
  refine ⟨fun i => shellWeight (size n) (shell a b i), fun _ => shellWeight_nonneg _ _,
    sum_shellWeight (size_pos n) ha hb, ?_⟩
  intro i hi x hx y hy
  exact kernel_bound (distance_lower c hnm i j a b ha' hb' (hz i hi) x hx y hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
