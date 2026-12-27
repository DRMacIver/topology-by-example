/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Saturate
public import TopologyByExample.Theorems.OpenApproximation.Packing
import Mathlib.Tactic.Linarith

/-!
# Uniform diagonal motion on arbitrary perforated squares

Double-size boxes on a square lattice capture every pair closer than one step.
The supports of the corresponding patches have radius twelve steps. Colour by the
two indices modulo twenty-four, giving disjoint supports within each colour.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

open OpenApproximation

namespace Grid

/-- Lattice of the given step size. -/
def point (s : ℝ) (i : ℤ × ℤ) : P := (i.1 * s, i.2 * s)

/-- The residue of one index modulo twenty-four. -/
def residue (n : ℤ) : Fin 24 := ⟨(n % 24).toNat, by omega⟩

/-- Colouring of the lattice by the two indices modulo twenty-four. -/
def colour (i : ℤ × ℤ) : Fin 24 × Fin 24 := (residue i.1, residue i.2)

variable {s : ℝ}

private theorem near_grid (hs : 0 < s) (x : ℝ) : ∃ i : ℤ, |x - i * s| < s := by
  let i := ⌊x / s⌋
  have h₁ : i * s ≤ x := (le_div_iff₀ hs).mp (Int.floor_le _)
  have h₂ : x < ((i : ℝ) + 1) * s := (div_lt_iff₀ hs).mp (Int.lt_floor_add_one _)
  exact ⟨i, abs_lt.mpr ⟨by linarith, by linarith⟩⟩

theorem exists_point (hs : 0 < s) (x : P) : ∃ i, x ∈ ball (point s i) s := by
  obtain ⟨i, hi⟩ := near_grid hs x.1
  obtain ⟨j, hj⟩ := near_grid hs x.2
  refine ⟨(i, j), ?_⟩
  rw [mem_ball, dist_eq_max]
  exact max_lt hi hj

private theorem same_index (hs : 0 < s) {i j : ℤ} (h : residue i = residue j)
    (hd : |(i : ℝ) * s - j * s| < 24 * s) : i = j := by
  have hm : (i % 24).toNat = (j % 24).toNat := congrArg Fin.val h
  rw [← sub_mul, abs_mul, abs_of_pos hs, mul_lt_mul_iff_left₀ hs] at hd
  have ht : -24 < i - j ∧ i - j < 24 := by exact_mod_cast abs_lt.mp hd
  omega

theorem disjoint (hs : 0 < s) (i j : ℤ × ℤ) (h : colour i = colour j) (hne : i ≠ j) :
    Disjoint (ball (point s i) (6 * (2 * s))) (ball (point s j) (6 * (2 * s))) := by
  apply disjoint_left.mpr
  intro z hz hz'
  have h₁ := mem_ball.mp hz
  have h₂ := mem_ball.mp hz'
  have hd : dist (point s i) (point s j) < 24 * s := by
    linarith [dist_triangle (point s i) z (point s j), dist_comm (point s i) z]
  exact hne (Prod.ext
    (same_index hs (congrArg Prod.fst h) ((fst_bound _ _).trans_lt hd))
    (same_index hs (congrArg Prod.snd h) ((snd_bound _ _).trans_lt hd)))

end Grid

variable {W : Square} {I : Set Square}

/-- A uniform bound, independent of the configuration, for motions containing a
fixed neighbourhood of the diagonal. -/
theorem Configuration.uniform (H : Configuration W I) (hf : I.Finite)
    {s : ℝ} (hs : 0 < s) :
    ∃ D : Motion changes (domain W I),
      (∀ x ∈ domain W I, ∀ y ∈ D.value x, dist x y ≤ 13824 * s) ∧
      ∀ x ∈ domain W I, ∀ y ∈ domain W I, dist x y < s → y ∈ D.value x := by
  have hb := compact_domain W I
  obtain ⟨F, hF⟩ := hb.elim_finite_subcover (fun i ↦ ball (Grid.point s i) s)
    (fun _ ↦ isOpen_ball) (fun x _ ↦ mem_iUnion.mpr (Grid.exists_point hs x))
  let U (i : F) := ball (Grid.point s i.val) (6 * (2 * s))
  have hu (i j : F) (he : Grid.colour i.val = Grid.colour j.val) (hn : i ≠ j) :
      Disjoint (U i) (U j) := Grid.disjoint hs _ _ he (mt Subtype.ext hn)
  have hd (i : F) (x : P) (hx : x ∈ U i) (y : P) (hy : y ∈ U i) : dist x y ≤ 24 * s := by
    linarith [dist_triangle x (Grid.point s i.val) y, dist_comm y (Grid.point s i.val),
      mem_ball.mp hx, mem_ball.mp hy]
  choose D hD hD' using fun i : F ↦ H.patch hf (Grid.point s i.val) (show 0 < 2 * s by linarith)
  obtain ⟨E, he, he'⟩ := Motion.pack hb D U (fun i ↦ Grid.colour i.val)
    (by linarith : 0 ≤ 24 * s) hD hu hd
  refine ⟨E, ?_, ?_⟩
  · intro x hx y hy
    have h := he' x hx y hy
    norm_num [Fintype.card_prod] at h
    linarith
  · intro x hx y hy hxy
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF hx)
    have h₁ := mem_ball.mp hxi
    have h₂ : dist y (Grid.point s i) ≤ 2 * s := by
      linarith [dist_triangle y x (Grid.point s i), dist_comm x y]
    exact he ⟨i, hi⟩ x hx (hD' _ x ⟨hx, mem_closedBall.mpr (by linarith)⟩ ⟨hy, h₂⟩)

end TopologyByExample.CarpetPolygon
