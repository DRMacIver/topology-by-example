/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Tactic.Linarith

/-!
# A sequence of square maps with separating level sets

The maps preserve the first coordinate and have a common right inverse on the bottom
half-square. In the top half-square, nested squares above a prescribed interval of
first coordinates force connected sets meeting two specified sheets to visit every
height at the next lower stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.BellamyMonotone

/-- The square at each stage of the construction. -/
abbrev Square := I × I

/-- The centers follow a dense sequence with each term repeated unboundedly often. -/
def center (n : ℕ) : I := denseSeq I (Nat.unpair n).1

/-- Horizontal distances from the center, measured on the scale of the current stage. -/
def offset (n : ℕ) (t : I) : ℝ := (n + 1 : ℝ) * dist t (center n)

/-- Arbitrarily late stages have their working interval inside any given neighborhood. -/
theorem exists_stage {t : I} {U : Set I} (hU : U ∈ 𝓝 t) (m : ℕ) :
    ∃ n ≥ m, center n ∈ U ∧ ∀ u, offset n u ≤ 1 → u ∈ U := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨j, hj⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq I) t (ε / 2) (by linarith)
  obtain ⟨k, hk⟩ := exists_nat_gt (2 / ε)
  let n := Nat.pair j (m + k)
  have hmn : m + k ≤ n := Nat.right_le_pair _ _
  have hd : dist (center n) t < ε / 2 := by
    simpa only [center, n, Nat.unpair_pair, dist_comm] using hj
  refine ⟨n, by omega, hball (Metric.mem_ball.mpr (by linarith)), fun u hu ↦ ?_⟩
  have hkn : (k : ℝ) ≤ n := by exact_mod_cast (show k ≤ n by omega)
  have hscale : 2 < (n + 1 : ℝ) * ε := (div_lt_iff₀ hε).mp (by linarith)
  have hdist : dist u (center n) < ε / 2 := by
    apply lt_of_mul_lt_mul_left _ (show 0 ≤ (n + 1 : ℝ) by positivity)
    unfold offset at hu
    linarith
  exact hball (Metric.mem_ball.mpr (by linarith [dist_triangle u (center n) t]))

/-- The level sets of this radius are the boundaries of nested rectangles. -/
def radius (n : ℕ) (p : Square) : ℝ :=
  max (offset n p.1) (4 * |(p.2 : ℝ) - 3 / 4|)

/-- Each radius is continuous on the whole square. -/
theorem continuous_radius (n : ℕ) : Continuous (radius n) := by
  unfold radius offset
  fun_prop

/-- The fold has value one outside the outer rectangle and zero at radius one half. -/
def fold (n : ℕ) (p : Square) : ℝ := |2 * min (radius n p) 1 - 1|

/-- The fold takes values in the unit interval. -/
theorem fold_le_one (n : ℕ) (p : Square) : fold n p ≤ 1 := by
  have hr : 0 ≤ radius n p := le_max_of_le_right (by positivity)
  have hm := le_min hr zero_le_one
  unfold fold
  exact abs_le.mpr ⟨by linarith, by linarith [min_le_right (radius n p) 1]⟩

/-- The second coordinate uses a linear branch below the rectangles. -/
def height (n : ℕ) (p : Square) : I :=
  ⟨min (2 * (p.2 : ℝ)) (fold n p),
   le_min (mul_nonneg (by norm_num) p.2.property.1) (abs_nonneg _),
   (min_le_right ..).trans (fold_le_one n p)⟩

/-- The bonding map preserves the first coordinate. -/
def bond (n : ℕ) : C(Square, Square) where
  toFun p := (p.1, height n p)
  continuous_toFun := by
    refine continuous_fst.prodMk (Continuous.subtype_mk ?_ _)
    have := continuous_radius n
    unfold fold
    fun_prop

/-- The lower preimage of a given height. -/
def low (x : I) : I := ⟨(x : ℝ) / 2, by constructor <;> linarith [x.property.1, x.property.2]⟩

/-- The lower branch lies outside the rectangle. -/
theorem le_radius_low (n : ℕ) (t x : I) : 1 ≤ radius n (t, low x) := by
  apply le_max_of_le_right
  change 1 ≤ 4 * |(x : ℝ) / 2 - 3 / 4|
  linarith [neg_le_abs ((x : ℝ) / 2 - 3 / 4), x.property.2]

/-- The lower branch supplies a right inverse independent of the stage and first coordinate. -/
@[simp] theorem bond_low (n : ℕ) (t x : I) : bond n (t, low x) = (t, x) := by
  refine Prod.ext rfl (Subtype.ext ?_)
  change min (2 * ((x : ℝ) / 2)) (fold n (t, low x)) = (x : ℝ)
  rw [fold, min_eq_right (le_radius_low ..)]
  rw [show 2 * ((x : ℝ) / 2) = (x : ℝ) by ring]
  norm_num
  exact x.property.2

/-- All bonding maps are surjective. -/
theorem surjective_bond (n : ℕ) : Surjective (bond n) :=
  fun ⟨t, x⟩ ↦ ⟨(t, low x), bond_low ..⟩

/-- The bottom edge is fixed pointwise. -/
@[simp] theorem bond_zero (n : ℕ) (t : I) : bond n (t, 0) = (t, 0) := by
  have hz : low 0 = 0 := Subtype.ext (by norm_num [low])
  simpa only [hz] using bond_low n t 0

/-- Inside the working rectangle, the radius determines the image height. -/
theorem height_eq {n : ℕ} {p : Square} (hr : radius n p ≤ 1) :
    (height n p : ℝ) = |2 * radius n p - 1| := by
  have hz : 1 ≤ 2 * (p.2 : ℝ) := by
    have h := (le_max_right _ _).trans hr
    linarith [neg_le_abs ((p.2 : ℝ) - 3 / 4)]
  change min (2 * (p.2 : ℝ)) (fold n p) = _
  rw [min_eq_right ((fold_le_one n p).trans hz), fold, min_eq_left hr]

/-- A second preimage of the desired height lies on an inner rectangle. -/
def high (x : I) : I :=
  ⟨(7 - (x : ℝ)) / 8, by constructor <;> linarith [x.property.1, x.property.2]⟩

/-- The radius of the upper preimage lies between zero and one half. -/
theorem radius_high (n : ℕ) (x : I) :
    radius n (center n, high x) = (1 - (x : ℝ)) / 2 := by
  simp only [radius, offset, dist_self, mul_zero, high]
  rw [abs_of_nonneg (by linarith [x.property.2]), max_eq_right (by linarith [x.property.2])]
  ring

/-- The upper branch maps to the same point at the chosen center. -/
@[simp] theorem bond_high (n : ℕ) (x : I) :
    bond n (center n, high x) = (center n, x) := by
  refine Prod.ext rfl (Subtype.ext ?_)
  have hr : radius n (center n, high x) ≤ 1 := by rw [radius_high]; linarith [x.property.1]
  change (height n (center n, high x) : ℝ) = (x : ℝ)
  rw [height_eq hr, radius_high, abs_of_nonpos (by linarith [x.property.1])]
  ring

/-- A connected set containing both preimages of one central point must map to every
height somewhere in the working interval. -/
theorem crosses_height {n : ℕ} {K : Set Square} (hK : IsPreconnected K)
    {x : I} (hhi : (center n, high x) ∈ K) (hlo : (center n, low x) ∈ K) (y : I) :
    ∃ p ∈ K, offset n p.1 ≤ 1 ∧ bond n p = (p.1, y) := by
  have hb : (1 + (y : ℝ)) / 2 ≤ 1 := by linarith [y.property.2]
  have ht : (1 + (y : ℝ)) / 2 ∈
      Icc (radius n (center n, high x)) (radius n (center n, low x)) := by
    rw [radius_high]
    exact ⟨by linarith [x.property.1, y.property.1], hb.trans (le_radius_low ..)⟩
  obtain ⟨p, hp, he⟩ :=
    hK.intermediate_value hhi hlo (continuous_radius n).continuousOn ht
  have hr : radius n p ≤ 1 := he.le.trans hb
  refine ⟨p, hp, (le_max_left _ _).trans hr, Prod.ext rfl (Subtype.ext ?_)⟩
  change (height n p : ℝ) = (y : ℝ)
  rw [height_eq hr, he, abs_of_nonneg (by linarith [y.property.1])]
  ring

end TopologyByExample.BellamyMonotone
