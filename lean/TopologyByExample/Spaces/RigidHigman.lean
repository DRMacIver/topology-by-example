/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Acyclic84Homology
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Rigidity of the 84-point Higman order

Call two points of a finite order adjacent if they are comparable. Every
point is adjacent to itself. An order automorphism preserves the number of
walks of each length starting at a point. On the 84-point acyclic order with
Higman fundamental group, the numbers of walks with three steps are
pairwise distinct, so the only automorphism is the identity.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.RigidHigman

open FinitePoset

/-- The upper set topology on the 84-point order. -/
abbrev Space := HomologyCert.Acyclic84.code.Space

/-- Sum a weight over all points comparable to `x`. -/
private def step (w : Space → ℕ) (x : Space) : ℕ :=
  ∑ y, if x ≤ y ∨ y ≤ x then w y else 0

private theorem step_equiv {w : Space → ℕ} {e : Space ≃ Space}
    (he : PreservesOrder e) (hw : ∀ x, w (e x) = w x) (x : Space) :
    step w (e x) = step w x :=
  (Fintype.sum_equiv e _ _ fun y ↦ by simp only [he _ _, hw]).symm

/-- Read a weight from a list indexed by the labels. -/
private def weight (l : List ℕ) (x : Space) : ℕ := l.getD x.val 0

/-- The number of points comparable to each point, including itself. -/
private def degrees : List ℕ := [
  7, 8, 8, 8, 8, 8, 8, 11, 10, 10, 11, 11, 11, 11, 12, 12, 13, 12, 19, 19, 20, 21, 21, 23, 24, 5,
  5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 9, 8, 9, 9, 11, 13, 11, 12, 11,
  11, 12, 15, 15, 16, 13, 7, 9, 9, 10, 11, 12, 14, 14, 15, 15, 18, 18, 31, 31, 33, 31, 15, 15, 23,
  38, 58, 60]

/-- The number of walks with two steps in the comparability relation from each point. -/
private def paths : List ℕ := [
  176, 208, 214, 215, 215, 215, 226, 324, 264, 273, 292, 259, 260, 261, 312, 310, 350, 282, 426,
  429, 456, 476, 477, 501, 507, 125, 116, 117, 130, 119, 121, 117, 119, 121, 119, 126, 131, 125,
  133, 154, 127, 160, 162, 162, 170, 159, 163, 211, 198, 229, 233, 300, 324, 265, 315, 278, 282,
  316, 390, 392, 422, 339, 127, 207, 207, 177, 226, 247, 295, 300, 321, 342, 425, 282, 449, 389,
  434, 360, 317, 321, 447, 508, 728, 727]

/-- The number of walks with three steps in the comparability relation from each point. -/
private def walks : List ℕ := [
  2477, 2919, 2978, 3011, 3023, 2992, 3261, 4614, 3797, 3926, 4137, 3709, 3774, 3723, 4523, 4542,
  5088, 4133, 6875, 6949, 7714, 8140, 8177, 8782, 8568, 1925, 1729, 1837, 2017, 1855, 1854, 1774,
  1777, 1823, 1748, 1904, 1984, 1982, 2148, 2336, 2009, 2488, 2469, 2522, 2672, 2534, 2632, 3388,
  3278, 3628, 3686, 4676, 5167, 4489, 5369, 4569, 4658, 5135, 6437, 6480, 6831, 5896, 2521, 3509,
  3609, 3742, 4284, 4802, 5630, 5780, 5967, 6473, 8030, 6504, 10287, 9085, 10029, 8401, 6479, 6520,
  9347, 11896, 16841, 16850]

private theorem step_one : ∀ x, step (fun _ ↦ 1) x = weight degrees x := by decide +kernel

private theorem step_degrees : ∀ x, step (weight degrees) x = weight paths x := by decide +kernel

private theorem step_paths : ∀ x, step (weight paths) x = weight walks x := by decide +kernel

private theorem walks_injective : ∀ x y, weight walks x = weight walks y → x = y := by
  decide +kernel

/-- The numbers of three-step walks in the comparability relation
distinguish every point. -/
theorem rigid : RigidSpace Space := by
  apply rigidSpace_iff.mpr
  intro e he x
  have h₁ x : weight degrees (e x) = weight degrees x := by
    simpa only [step_one] using step_equiv he (w := fun _ ↦ 1) (fun _ ↦ rfl) x
  have h₂ x : weight paths (e x) = weight paths x := by
    simpa only [step_degrees] using step_equiv he h₁ x
  have h₃ : weight walks (e x) = weight walks x := by
    simpa only [step_paths] using step_equiv he h₂ x
  exact walks_injective _ _ h₃

end TopologyByExample.RigidHigman
