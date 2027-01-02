/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Real
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.SparseTwin005
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Topology.Order.Lattice

/-!
# Cozero sets as level sets of pointwise null sequences

Every point in a cozero set attains the value one in some member
of a continuous sequence, every point outside it sees only zeros,
and each point sees only finitely many nonzero values. Flattening
such sequences for a point-finite family retains the last property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set X}

/-- Continuous functions supported in U whose level-one sets cover U
and which are eventually zero at every point. -/
theorem IsCozero.exists_bumps (h : IsCozero U) :
    ∃ b : ℕ → C(X, ℝ), (∀ x ∉ U, ∀ k, b k x = 0) ∧
      (∀ x ∈ U, ∃ k, b k x = 1) ∧ ∀ x, ∀ᶠ k in atTop, b k x = 0 := by
  obtain ⟨f, hf, he⟩ := h
  let t (x) := |f x|
  have ht : Continuous t := hf.abs
  have hp (x) (hx : x ∈ U) : 0 < t x :=
    abs_pos.mpr fun h ↦ (he.subset (show x ∈ f ⁻¹' {0} from h)) hx
  let b (k : ℕ) : C(X, ℝ) :=
    ⟨fun x ↦ min 1 (min (((k : ℝ) + 1) * t x) (max 0 (2 - k * t x))),
      continuous_const.min ((continuous_const.mul ht).min
        (continuous_const.max (continuous_const.sub (continuous_const.mul ht))))⟩
  have h0 (x) (hx : x ∉ U) (k : ℕ) : b k x = 0 := by
    have ht0 : t x = 0 := abs_eq_zero.mpr (he.symm.subset hx)
    simp only [b, ContinuousMap.coe_mk, ht0, mul_zero, sub_zero, max_eq_right (by norm_num :
      (0 : ℝ) ≤ 2), min_eq_left (by norm_num : (0 : ℝ) ≤ 2), min_eq_right zero_le_one]
  refine ⟨b, h0, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · let k := ⌊1 / t x⌋₊
    have hlo : (k : ℝ) * t x ≤ 1 :=
      (le_div_iff₀ (hp x hx)).mp (Nat.floor_le (div_nonneg zero_le_one (hp x hx).le))
    have hhi : 1 < ((k : ℝ) + 1) * t x :=
      (div_lt_iff₀ (hp x hx)).mp (Nat.lt_floor_add_one _)
    exact ⟨k, min_eq_left (le_min hhi.le (le_max_of_le_right (by linarith)))⟩
  by_cases hx : x ∈ U
  · obtain ⟨N, hN⟩ := exists_nat_gt (2 / t x)
    filter_upwards [eventually_ge_atTop N] with k hk
    have hbig : 2 < (k : ℝ) * t x :=
      (div_lt_iff₀ (hp x hx)).mp (hN.trans_le (Nat.cast_le.mpr hk))
    have hpos : 0 ≤ ((k : ℝ) + 1) * t x := mul_nonneg (by positivity) (hp x hx).le
    exact (show min 1 (min (((k : ℝ) + 1) * t x) (max 0 (2 - k * t x))) = 0 by
      rw [max_eq_left (sub_nonpos.mpr hbig.le), min_eq_right hpos, min_eq_right zero_le_one])
  exact .of_forall (h0 x hx)

/-- Countably many continuous rows, each eventually zero, can be put
into one sequence provided only finitely many rows are active per point. -/
theorem flatten_bumps {b : ℕ → ℕ → C(X, ℝ)} (he : ∀ m x, ∀ᶠ k in atTop, b m k x = 0)
    (x : X) {N : ℕ} (hn : ∀ m ≥ N, ∀ k, b m k x = 0) :
    ∀ᶠ p : ℕ in atTop, b p.unpair.1 p.unpair.2 x = 0 := by
  have h (m : ℕ) : ∀ᶠ p : ℕ in atTop, p.unpair.1 = m → b p.unpair.1 p.unpair.2 x = 0 := by
    obtain ⟨K, hk⟩ := eventually_atTop.mp (he m x)
    obtain ⟨M, hM⟩ := ((finite_Iio K).image (Nat.pair m)).bddAbove
    filter_upwards [eventually_gt_atTop M] with p hp hm
    rw [hm]
    apply hk
    exact le_of_not_gt fun h ↦ hp.not_ge (hM ⟨p.unpair.2, h, hm ▸ Nat.pair_unpair p⟩)
  filter_upwards [(eventually_all_finite (finite_Iio N)).mpr (fun i _ ↦ h i)] with p hp
  rcases lt_or_ge p.unpair.1 N with hi | hi
  · exact hp _ hi rfl
  exact hn _ hi _

end TopologyByExample
