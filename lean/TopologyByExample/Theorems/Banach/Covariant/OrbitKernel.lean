/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Covariant.OrbitDifference
import Mathlib.Topology.Order.Compact
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Vanishing weak derivatives of Lipschitz orbits

If the difference quotients along a direction have weak ultralimit
zero, the corresponding translation fixes the vector. A telescoping
sum tests the total displacement against a varying vector in a compact
orbit segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped InnerProductSpace

namespace TopologyByExample.Banach.IsometricRepresentation

variable {K V : Type*} [NormedAddCommGroup K] [NormedSpace ℝ K] [NormedAddCommGroup V]
  [InnerProductSpace ℝ V] (U : IsometricRepresentation K V)

/-- The displacement of an orbit admits a finite difference test on the
compact segment of translates of any given test vector. -/
theorem exists_difference_test (v w : V) (x : K) (n : ℕ) :
    ∃ t ∈ Icc (0 : ℝ) 1,
      |⟪w, U.act x v - v⟫_ℝ| ≤ |⟪U.act (-(t • x)) w, U.difference v x n⟫_ℝ| := by
  let q := (n : ℝ) + 1
  have hq : 0 < q := by unfold q; positivity
  let y := q⁻¹ • x
  let f (k : ℕ) := ⟪w, U.act ((k : ℝ) • y) v⟫_ℝ
  let D := |⟪w, U.act x v - v⟫_ℝ|
  have hd : D = |∑ k ∈ Finset.range (n + 1), (f (k + 1) - f k)| := by
    rw [Finset.sum_range_sub]
    have he : q • y = x := smul_inv_smul₀ hq.ne' x
    simp only [D, f, Nat.cast_add, Nat.cast_one, Nat.cast_zero, zero_smul, U.zero_act,
      inner_sub_right, show ((n : ℝ) + 1) • y = x from he]
  by_contra! h
  have hb (k : ℕ) (hk : k ∈ Finset.range (n + 1)) :
      q * |f (k + 1) - f k| < D := by
    have ht : (k : ℝ) / q ∈ Icc (0 : ℝ) 1 := by
      refine ⟨by positivity, (div_le_one hq).mpr ?_⟩
      unfold q
      exact_mod_cast (Finset.mem_range.mp hk).le
    have hh := h _ ht
    rw [div_eq_mul_inv, mul_smul, ← U.inner_act, difference, map_smul, map_sub, ← U.add_act,
      inner_smul_right, inner_sub_right, abs_mul, abs_of_pos hq] at hh
    simpa only [f, Nat.cast_add, Nat.cast_one, add_smul, one_smul] using hh
  have hs := Finset.sum_lt_sum_of_nonempty (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)) hb
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, Nat.cast_succ,
    ← Finset.mul_sum] at hs
  have hle := Finset.abs_sum_le_sum_abs (fun k ↦ f (k + 1) - f k) (Finset.range (n + 1))
  exact (lt_of_mul_lt_mul_left hs hq.le).not_ge (hd.trans_le hle)

/-- A zero weak derivative forces the corresponding translation to fix
the vector. -/
theorem act_eq_of_difference {v : V} {x : K} {B : ℝ}
    (hb : ∀ n, ‖U.difference v x n‖ ≤ B)
    (h : ∀ w, Tendsto (fun n ↦ ⟪w, U.difference v x n⟫_ℝ) (hyperfilter ℕ) (𝓝 0)) :
    U.act x v = v := by
  let w := U.act x v - v
  choose t ht he using U.exists_difference_test v w x
  have ht' : ((hyperfilter ℕ).map t : Filter ℝ) ≤ 𝓟 (Icc (0 : ℝ) 1) := by
    rw [le_principal_iff, Ultrafilter.coe_map, Filter.mem_map]
    exact Filter.univ_mem' ht
  obtain ⟨a, -, ha⟩ := isCompact_Icc.ultrafilter_le_nhds _ ht'
  have ht₀ : Tendsto t (hyperfilter ℕ) (𝓝 a) := by rwa [Ultrafilter.coe_map] at ha
  have hw := tendsto_inner_of_weak
    (((U.continuous_act w).tendsto _).comp (ht₀.smul_const x).neg)
    (y := (0 : V)) (fun u ↦ by rw [inner_zero_right]; exact h u) hb
  have hz := ge_of_tendsto hw.abs (Eventually.of_forall he)
  rw [inner_zero_right, abs_zero] at hz
  change |⟪w, w⟫_ℝ| ≤ 0 at hz
  exact sub_eq_zero.mp (inner_self_eq_zero.mp (abs_nonpos_iff.mp hz))

end TopologyByExample.Banach.IsometricRepresentation
