/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerShuffleGrid
import TopologyByExample.Spaces.CWPowerClasses
import Mathlib.Tactic.FinCases

/-!
# Vanishing on the product of two based edges

Fix the second edge. A two-cocycle evaluated on the two triangles of
a square gives a one-cocycle in the first edge by the triangular prism
identity. If first homology vanishes, this one-cocycle is exact and so
evaluates to zero on based edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWPower.Shuffle

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (μ : C(X × X, Y))
  (a : Co Y 2) {o : X}

/-- Restrict the map to the first axis. -/
def axis (o : X) : C(X, Y) :=
  μ.comp (ContinuousMap.prodMk (ContinuousMap.id X) (ContinuousMap.const X o))

/-- A constant index in the second factor gives the first axis. -/
theorem grid_axis {n : ℕ} (s : Simplex X 2) (t : Simplex X n) (ht : Based o t)
    (k : Fin (n + 1)) : grid μ s t ![0, 1, 2] ![k, k, k] = (axis μ o).comp s := by
  have hi : (![0, 1, 2] : Fin 3 → Fin 3) = id := by decide
  have hk : (![k, k, k] : Fin 3 → Fin (n + 1)) = fun _ ↦ k := by
    funext i
    fin_cases i <;> rfl
  rw [hi, hk]
  ext w
  simp only [grid, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_id,
    StdSimplex.map_const, ht _]
  rfl

/-- First triangle in a product of edges. -/
def xy (s t : Simplex X 1) : Simplex Y 2 := grid μ s t ![0, 1, 1] ![0, 0, 1]

/-- Second triangle in a product of edges. -/
def yx (s t : Simplex X 1) : Simplex Y 2 := grid μ s t ![0, 0, 1] ![0, 1, 1]

private def mixed (t : Simplex X 1) : Co X 1 :=
  ofFn fun s ↦ atSimplex a (xy μ s t) + atSimplex a (yx μ s t)

private def diag₁ (s : Simplex X 2) (t : Simplex X 1) : F :=
  atSimplex a (grid μ s t ![0, 1, 2] ![0, 0, 1])

private def diag₂ (s : Simplex X 2) (t : Simplex X 1) : F :=
  atSimplex a (grid μ s t ![0, 1, 2] ![0, 1, 1])

variable (s : Simplex X 2) (t : Simplex X 1)

private theorem first_prism :
    atSimplex (δ a) (xxy μ s t) =
      atSimplex a (xy μ (s.comp (stdFaceMap 0)) t) +
      atSimplex a (xy μ (s.comp (stdFaceMap 1)) t) +
      diag₁ μ a s t + atSimplex a (grid μ s t ![0, 1, 2] ![0, 0, 0]) := by
  rw [atSimplex_δ, Fin.sum_univ_four]
  simp only [xxy, xy, diag₁, grid_face, grid_left]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg₂ (grid μ s t) (by decide) (by decide))

private theorem second_prism :
    atSimplex (δ a) (xyx μ s t) =
      atSimplex a (yx μ (s.comp (stdFaceMap 0)) t) +
      diag₂ μ a s t + diag₁ μ a s t +
      atSimplex a (xy μ (s.comp (stdFaceMap 2)) t) := by
  rw [atSimplex_δ, Fin.sum_univ_four]
  simp only [xyx, xy, yx, diag₁, diag₂, grid_face, grid_left]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg₂ (grid μ s t) (by decide) (by decide))

private theorem third_prism :
    atSimplex (δ a) (yxx μ s t) =
      atSimplex a (grid μ s t ![0, 1, 2] ![1, 1, 1]) + diag₂ μ a s t +
      atSimplex a (yx μ (s.comp (stdFaceMap 1)) t) +
      atSimplex a (yx μ (s.comp (stdFaceMap 2)) t) := by
  rw [atSimplex_δ, Fin.sum_univ_four]
  simp only [yxx, yx, diag₂, grid_face, grid_left]
  repeat' apply congrArg₂ (· + ·)
  all_goals exact congrArg (atSimplex a) (congrArg₂ (grid μ s t) (by decide) (by decide))

private theorem arrange (u₀ u₁ u₂ v₀ v₁ v₂ i j e : F) :
    u₀ + u₁ + i + e + (v₀ + j + i + u₂) + (e + j + v₁ + v₂) =
      u₀ + v₀ + (u₁ + v₁) + (u₂ + v₂) := by
  conv_rhs =>
    rw [← add_zero (_ + _), ← twice i, ← add_zero (_ + _), ← twice j,
      ← add_zero (_ + _), ← twice e]
  ac_rfl

private theorem prism_delta (ht : Based o t) :
    atSimplex (δ a) (xxy μ s t) + atSimplex (δ a) (xyx μ s t) +
        atSimplex (δ a) (yxx μ s t) = atSimplex (δ (mixed μ a t)) s := by
  rw [first_prism, second_prism, third_prism, grid_axis μ s t ht 0, grid_axis μ s t ht 1,
    atSimplex_δ, Fin.sum_univ_three]
  simp only [mixed, atSimplex_ofFn]
  apply arrange

private theorem mixed_closed (ha : δ a = 0) (ht : Based o t) : δ (mixed μ a t) = 0 := by
  apply co_ext
  intro u
  rw [← prism_delta μ a u t ht, ha]
  simp [atSimplex]

/-- The two triangles of a product of based edges cancel against a cocycle
when the first homology of the input vanishes. -/
theorem mixed_zero (ha : δ a = 0) (h₁ : Subsingleton (SingularHomology F X 1))
    (u v : Simplex X 1) (hu : Based o u) (hv : Based o v) :
    atSimplex a (xy μ u v) + atSimplex a (yx μ u v) = 0 := by
  have hm := mixed_closed μ a v ha hv
  have ex := (cls_zero_iff (mixed μ a v) hm).mp (LinearMap.ext fun x ↦ by
    rw [h₁.elim x 0, map_zero, map_zero])
  suffices h : atSimplex (mixed μ a v) u = 0 by
    simpa only [mixed, atSimplex_ofFn] using h
  obtain ⟨b, hb⟩ := ex
  rw [← hb, atSimplex_δ, Fin.sum_univ_two]
  have h : u.comp (stdFaceMap 0) = u.comp (stdFaceMap 1) := by
    ext w
    rw [show w = StdSimplex.single 0 from Subsingleton.elim _ _]
    simp only [stdFaceMap, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
      StdSimplex.map_single, hu _]
  rw [h, twice]

end TopologyByExample.CWPower.Shuffle
