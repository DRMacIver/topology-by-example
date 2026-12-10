/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Tactic

/-!
# A finite-coordinate metric on a suspension

The two signs in every coordinate record the sum of the vertical distance and the sup distance
between the scaled horizontal coordinates. All coordinates lie in the unit ball at every stage.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- Radius of a latitude at height `t`. -/
def radius (t : I) : ℝ := min (t : ℝ) (1 - t)

/-- A point of the suspension in signed coordinates. -/
def liftPoint {J : Type} (l : ℝ) (t : I) (x : J → ℝ) : (Bool × J) → ℝ :=
  fun k ↦ (t : ℝ) + (if k.1 then 1 else -1) * l * radius t * x k.2

/-- The set traced out by the latitudes of a suspension. -/
def susp {J : Type} (l : ℝ) (S : Set (J → ℝ)) : Set ((Bool × J) → ℝ) :=
  {p | ∃ t : I, ∃ x ∈ S, p = liftPoint l t x}

/-- A two-point model for the zero-dimensional sphere. -/
def base : Set (Unit → ℝ) := {x | x () = 0 ∨ x () = 1}

/-- A uniform linear bound on the displacements needed to shrink each finite configuration. -/
def Shrinks {J : Type} [Fintype J] (S : Set (J → ℝ)) (C : ℝ) : Prop :=
  ∀ (a : Type) [Fintype a] [Nonempty a] (p : a → S) (D : ℝ), 0 < D →
    (∀ i j, dist (p i) (p j) ≤ D) →
      ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → S, (∀ i, dist (q i) (p i) ≤ C * h) ∧
        ∀ i j, dist (q i) (q j) ≤ D - h

/-- All base coordinates have absolute value at most one. -/
def BoundedCoords {J : Type} (S : Set (J → ℝ)) : Prop := ∀ x ∈ S, ∀ j, |x j| ≤ 1

/-- The radius is nonnegative. -/
theorem radius_nonneg (t : I) : 0 ≤ radius t := le_min t.property.1 (sub_nonneg.mpr t.property.2)

/-- The radius changes by at most the height displacement. -/
theorem radius_lipschitz (s t : I) : |radius s - radius t| ≤ |(s : ℝ) - t| := by
  dsimp [radius]
  rcases le_total (s : ℝ) (1 - s) with hs | hs <;>
    rcases le_total (t : ℝ) (1 - t) with ht | ht <;>
    simp only [min_eq_left, min_eq_right, hs, ht, abs_le, le_abs_self] <;>
    grind [abs_le, le_abs_self, neg_le_abs]

/-- The signed coordinate bounds persist through a suspension with a small horizontal weight. -/
theorem bounded_susp {J : Type} {S : Set (J → ℝ)} (hS : BoundedCoords S)
    {l : ℝ} (hl : 0 ≤ l) (hl' : l ≤ 1) : BoundedCoords (susp l S) := by
  rintro _ ⟨t, x, hx, rfl⟩ ⟨b, j⟩
  have hb := hS x hx j
  have hr := radius_nonneg t
  have ha : |l * radius t * x j| ≤ radius t :=
    calc
      _ = l * radius t * |x j| := by rw [abs_mul, abs_of_nonneg (mul_nonneg hl hr)]
      _ ≤ l * radius t := mul_le_of_le_one_right (mul_nonneg hl hr) hb
      _ ≤ 1 * radius t := mul_le_mul_of_nonneg_right hl' hr
      _ = _ := one_mul _
  have h1 := min_le_left (t : ℝ) (1 - t)
  have h2 := min_le_right (t : ℝ) (1 - t)
  change radius t ≤ (t : ℝ) at h1
  change radius t ≤ 1 - (t : ℝ) at h2
  rw [abs_le] at ha ⊢
  cases b <;> simp [liftPoint] <;> constructor <;> linarith [t.property.1]

variable {J : Type} [Fintype J] [Nonempty J]

/-- A sup distance of finite vectors is attained by some coordinate. -/
theorem dist_attained (u v : J → ℝ) : ∃ j, |u j - v j| = dist u v := by
  by_cases h : 0 < dist u v
  · obtain ⟨j, hj⟩ := ((dist_pi_eq_iff h).mp (rfl : dist u v = _)).1
    exact ⟨j, hj⟩
  · obtain rfl := dist_eq_zero.mp (le_antisymm (not_lt.mp h) dist_nonneg)
    exact ⟨Classical.arbitrary J, by simp⟩

/-- The horizontal vector before its two signs are introduced. -/
def horizontal (l : ℝ) (t : I) (x : J → ℝ) : J → ℝ := fun j ↦ l * radius t * x j

/-- The signed model realizes the sum of the vertical and horizontal distances. -/
theorem dist_lift (l : ℝ) (s t : I) (x y : J → ℝ) :
    dist (liftPoint l s x) (liftPoint l t y) =
      |(s : ℝ) - t| + dist (horizontal l s x) (horizontal l t y) := by
  let A := (s : ℝ) - t
  let B (j : J) := horizontal l s x j - horizontal l t y j
  have hpos (j : J) :
      liftPoint l s x (true, j) - liftPoint l t y (true, j) = A + B j := by
    simp [liftPoint, horizontal, A, B]
    ring
  have hneg (j : J) :
      liftPoint l s x (false, j) - liftPoint l t y (false, j) = A - B j := by
    simp [liftPoint, horizontal, A, B]
    ring
  apply le_antisymm
  · apply (dist_pi_le_iff (add_nonneg (abs_nonneg _) dist_nonneg)).2
    rintro ⟨b, j⟩
    have hj : |B j| ≤ _ := dist_le_pi_dist (horizontal l s x) (horizontal l t y) j
    cases b
    · rw [Real.dist_eq, hneg]
      exact (abs_sub _ _).trans (add_le_add_right hj _)
    · rw [Real.dist_eq, hpos]
      exact (abs_add_le _ _).trans (add_le_add_right hj _)
  · obtain ⟨j, hj⟩ := dist_attained (horizontal l s x) (horizontal l t y)
    have h1 := dist_le_pi_dist (liftPoint l s x) (liftPoint l t y) (true, j)
    have h2 := dist_le_pi_dist (liftPoint l s x) (liftPoint l t y) (false, j)
    rw [Real.dist_eq, hpos] at h1
    rw [Real.dist_eq, hneg] at h2
    change |B j| = _ at hj
    change |A| + _ ≤ _
    rw [← hj]
    grind [abs_le, abs_of_nonneg, abs_of_nonpos, le_abs_self, neg_le_abs]

/-- The horizontal metric on a single latitude is a scalar multiple of the base metric. -/
theorem same_height (l : ℝ) (hl : 0 ≤ l) (t : I) (x y : J → ℝ) :
    dist (liftPoint l t x) (liftPoint l t y) = l * radius t * dist x y := by
  rw [dist_lift]
  change |(t : ℝ) - t| + dist ((l * radius t) • x) ((l * radius t) • y) = _
  simp [dist_smul₀, Real.norm_eq_abs, abs_of_nonneg hl, abs_of_nonneg (radius_nonneg t)]

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
