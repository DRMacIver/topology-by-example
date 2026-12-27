/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.CoordinateAxes
public import TopologyByExample.Theorems.BanachCK.C0Dual

/-!
# Coordinate bounds on operators from c₀

The scalar matrix of an operator from c₀ into a function space has
absolutely summable rows, uniformly bounded in ℓ¹ by the operator
norm. For an embedding its columns are bounded away from zero in the
uniform norm. Both estimates hold for arbitrary index sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

open Banach

/-- The dual norm is the sum of the absolute weights for every locally compact
scattered Hausdorff space. -/
theorem dual_norm_eq_tsum {X : Type*} [TopologicalSpace X] [T2Space X]
    [WeaklyLocallyCompactSpace X] [ScatteredSpace X] (L : C₀(X, ℝ) →L[ℝ] ℝ) :
    ‖L‖ = ∑' x, |dualEquivL1 X L x| := by
  have h := lp.norm_eq_tsum_rpow (by simp) (dualEquivL1 X L)
  simpa [Real.norm_eq_abs] using h

variable {I : Type*} [TopologicalSpace I] [DiscreteTopology I]

/-- Individual weights of a functional on c₀ are read off on the coordinate vectors. -/
theorem dualEquivL1_apply_unit (L : C₀(I, ℝ) →L[ℝ] ℝ) (i : I) :
    dualEquivL1 I L i = L (c0Unit i) := by
  rw [dual_eq_tsum L, tsum_eq_single i]
  · rw [c0Unit_self, mul_one]
  exact fun j h ↦ by rw [c0Unit_other h, mul_zero]

/-- A bounded scalar functional on c₀ has countably many nonzero coordinates. -/
theorem countable_unit_support (L : C₀(I, ℝ) →L[ℝ] ℝ) :
    {i : I | L (c0Unit i) ≠ 0}.Countable := by
  simpa only [dualEquivL1_apply_unit] using countable_support_dual L

/-- Every finite sum of the absolute values on the unit vectors is bounded by
the norm of the functional. -/
theorem sum_abs_unit_le (L : C₀(I, ℝ) →L[ℝ] ℝ) (s : Finset I) :
    ∑ i ∈ s, |L (c0Unit i)| ≤ ‖L‖ := by
  rw [dual_norm_eq_tsum]
  simp_rw [← dualEquivL1_apply_unit]
  exact (summable_abs_l1 _).sum_le_tsum _ fun _ _ ↦ abs_nonneg _

/-- A linear embedding has a common positive lower bound on the coordinate vectors. -/
theorem exists_lt_norm_unit {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {T : C₀(I, ℝ) →L[ℝ] F} (h : IsEmbedding T) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ i : I, ε < ‖T (c0Unit i)‖ := by
  obtain ⟨C, hc⟩ := T.antilipschitz_of_isEmbedding h
  have hC : 0 < (C : ℝ) + 1 := by positivity
  refine ⟨1 / (C + 1 : ℝ), one_div_pos.mpr hC, fun i ↦ ?_⟩
  have hi := T.bound_of_antilipschitz hc (c0Unit i)
  rw [norm_c0Unit] at hi
  have hp : 0 < ‖T (c0Unit i)‖ := by
    by_contra! hn
    exact not_lt_of_ge (hi.trans (mul_nonpos_of_nonneg_of_nonpos C.coe_nonneg hn)) zero_lt_one
  rw [div_lt_iff₀ hC, mul_comm, add_mul, one_mul]
  exact hi.trans_lt (lt_add_of_pos_right _ hp)

variable {X : Type*} [TopologicalSpace X]

/-- The absolute row sums are bounded by the operator norm. -/
theorem sum_abs_apply_unit_le (T : C₀(I, ℝ) →L[ℝ] C₀(X, ℝ)) (x : X) (s : Finset I) :
    ∑ i ∈ s, |T (c0Unit i) x| ≤ ‖T‖ := by
  refine (sum_abs_unit_le ((eval x).comp T) s).trans ?_
  exact ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _) fun f ↦
    (norm_apply_le (T f) x).trans (T.le_opNorm f)

/-- The strict superlevel sets of the columns have uniformly bounded multiplicity. -/
theorem bounded_multiplicity_unit (T : C₀(I, ℝ) →L[ℝ] C₀(X, ℝ)) {ε : ℝ} (he : 0 < ε) :
    ∃ M : ℕ, ∀ s : Finset I, (⋂ i ∈ s, {x : X | ε < ‖T (c0Unit i) x‖}).Nonempty →
      s.card ≤ M := by
  obtain ⟨M, hM⟩ := exists_nat_gt (‖T‖ / ε)
  refine ⟨M, fun s ⟨x, hx⟩ ↦ ?_⟩
  have h : (s.card : ℝ) * ε ≤ ‖T‖ := by
    refine le_trans ?_ (sum_abs_apply_unit_le T x s)
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi ↦ (show ε < ‖T (c0Unit i) x‖ from
      mem_iInter₂.mp hx i hi).le.trans_eq (Real.norm_eq_abs _)
  exact_mod_cast ((le_div_iff₀ he).mpr h).trans hM.le

end TopologyByExample.BanachCK.C0
