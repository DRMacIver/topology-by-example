/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Differential
public import TopologyByExample.Theorems.TriangleGroups.Dual.Coordinates
public import TopologyByExample.Theorems.TriangleGroups.Dual.Incidence

/-!
# Incidence relations in the upper degrees

The degree-three boundary records two vertex sums and the mixed square
relation. In degree four each coefficient of a boundary is the sum of
the two incident coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Product

open Finset

private def atCell {S : Type} (a : S) : Ch S →ₗ[ℤ] ℤ := Finsupp.lapply a

@[simp] private theorem atCell_apply {S : Type} (a : S) (x) : atCell a x = x a := rfl

variable {t u : Signature}

theorem D₄_i12 (z : Ch (C₄ t u)) (x : t.W) (y : u.W) (i : Fin 3) :
    D₄ t u z (i12 (edge x i) y) = z (x, y) + z (x * t.s i, y) := by
  have he : (atCell (i12 (edge x i) y)).comp (D₄ t u) =
      atCell (x, y) + atCell (x * t.s i, y) := by
    apply ext₄
    intro a b
    simp [D₄, d₂_coeff, add_mul]
  exact DFunLike.congr_fun he z

theorem D₄_i21 (z : Ch (C₄ t u)) (x : t.W) (y : u.W) (j : Fin 3) :
    D₄ t u z (i21 x (edge y j)) = z (x, y) + z (x, y * u.s j) := by
  have he : (atCell (i21 x (edge y j))).comp (D₄ t u) =
      atCell (x, y) + atCell (x, y * u.s j) := by
    apply ext₄
    intro a b
    simp [D₄, d₂_coeff, mul_add]
  exact DFunLike.congr_fun he z

theorem D₃_i11 (z : Ch (C₃ t u)) (x : t.W) (y : u.W) (i j : Fin 3) :
    D₃ t u z (i11 (edge x i) (edge y j)) =
      z (i21 x (edge y j)) + z (i21 (x * t.s i) (edge y j)) -
        (z (i12 (edge x i) y) + z (i12 (edge x i) (y * u.s j))) := by
  have he : (atCell (i11 (edge x i) (edge y j))).comp (D₃ t u) =
      atCell (i21 x (edge y j)) + atCell (i21 (x * t.s i) (edge y j)) -
        (atCell (i12 (edge x i) y) + atCell (i12 (edge x i) (y * u.s j))) := by
    apply ext₃ <;> intro a b <;> simp [D₃, d₂_coeff, add_mul, mul_add]
  exact DFunLike.congr_fun he z

theorem D₃_i02 (z : Ch (C₃ t u)) (d : t.D) (y : u.W) (i : Fin 3)
    (h : orderOf (t.rot i) = t.n i) :
    D₃ t u z (i02 (vertex d.val i) y) =
      ∑ k ∈ range (t.n i), (z (i12 (edge (around d i k).val (i + 1)) y) -
        z (i12 (edge (around d i k).val (i + 2)) y)) := by
  have he : (atCell (i02 (vertex d.val i) y)).comp (D₃ t u) =
      ∑ k ∈ range (t.n i), (atCell (i12 (edge (around d i k).val (i + 1)) y) -
        atCell (i12 (edge (around d i k).val (i + 2)) y)) := by
    apply ext₃
    · intro a b
      simp [D₃, LinearMap.sum_apply]
    · intro a b
      simp [D₃, LinearMap.sum_apply, -vertex_even, d₁_coeff a d i h, sum_mul, sub_mul]
  simpa only [LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.sub_apply, atCell_apply]
    using DFunLike.congr_fun he z

theorem D₃_i20 (z : Ch (C₃ t u)) (x : t.W) (e : u.D) (j : Fin 3)
    (h : orderOf (u.rot j) = u.n j) :
    D₃ t u z (i20 x (vertex e.val j)) =
      ∑ k ∈ range (u.n j), (z (i21 x (edge (around e j k).val (j + 1))) -
        z (i21 x (edge (around e j k).val (j + 2)))) := by
  have he : (atCell (i20 x (vertex e.val j))).comp (D₃ t u) =
      ∑ k ∈ range (u.n j), (atCell (i21 x (edge (around e j k).val (j + 1))) -
        atCell (i21 x (edge (around e j k).val (j + 2)))) := by
    apply ext₃
    · intro a b
      simp [D₃, LinearMap.sum_apply, -vertex_even, d₁_coeff b e j h, mul_sum, mul_sub]
    · intro a b
      simp [D₃, LinearMap.sum_apply]
  simpa only [LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.sub_apply, atCell_apply]
    using DFunLike.congr_fun he z

end TopologyByExample.TriangleGroups.Dual.Product
