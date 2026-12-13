/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Analysis.Normed.Operator.Compact.FredholmAlternative
public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rows

/-!
# The obstruction from a missing row

If two operators agree asymptotically on vectors supported on tails, their
difference is compact. The Fredholm alternative then rules out simultaneous
bijectivity of one and injectivity without surjectivity of the other.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open BoundedContinuousFunction

private abbrev V := ℕ →ᵇ ℝ

/-- Retain just the first m entries. -/
private def trunc (m : ℕ) : V →L[ℝ] V :=
  rows (fun i => Finsupp.single i (if i < m then 1 else 0)) (by
    refine ⟨1, fun i => ?_⟩
    by_cases hi : i < m <;> simp [hi])

private theorem trunc_apply (m : ℕ) (v : V) (n : ℕ) :
    trunc m v n = if n < m then v n else 0 := by
  unfold trunc
  rw [rows_apply]
  by_cases h : n < m <;> simp [h]

private theorem trunc_compact (m : ℕ) : IsCompactOperator (trunc m) := by
  let D : V →L[ℝ] (Fin m → ℝ) :=
    ContinuousLinearMap.pi fun i => evalCLM ℝ i.val
  let E : (Fin m → ℝ) →ₗ[ℝ] V := {
    toFun := fun v => mkOfBound
      ⟨fun i => if h : i < m then v ⟨i,h⟩ else 0, continuous_of_discreteTopology⟩
      (‖v‖ + ‖v‖) (fun i j => by
        have bound (i : ℕ) : ‖if h : i < m then v ⟨i,h⟩ else 0‖ ≤ ‖v‖ := by
          split
          · exact norm_le_pi_norm _ _
          · simp
        exact (dist_le_norm_add_norm _ _).trans (add_le_add (bound i) (bound j)))
    map_add' := fun x y => by ext i; by_cases h : i < m <;> simp [h]
    map_smul' := fun c x => by ext i; by_cases h : i < m <;> simp [h] }
  let F : (Fin m → ℝ) →L[ℝ] V := ⟨E, E.continuous_of_finiteDimensional⟩
  have eq : (trunc m : V → V) = F ∘ D := by
    funext v
    ext i
    rw [trunc_apply]
    change _ = if h : i < m then v i else 0
    simp
  rw [eq]
  exact (isCompactOperator_of_locallyCompactSpace_dom D).clm_comp F

theorem operator_obstruction (A B : (ℕ →ᵇ ℝ) →L[ℝ] (ℕ →ᵇ ℝ))
    (ha : Injective A) (ha' : ¬ Surjective A) (hb : Bijective B)
    (h : ∀ ε : ℝ, 0 < ε → ∃ M : ℕ, ∀ (v : ℕ →ᵇ ℝ), ‖v‖ ≤ 1 →
      (∀ m < M, v m = 0) → ∀ n, |A v n - B v n| ≤ ε) : False := by
  let D := B - A
  have compact : IsCompactOperator D := by
    have cl : IsClosed {T : V →L[ℝ] V | IsCompactOperator T} :=
      isClosed_setOfPred_isCompactOperator
    change D ∈ {T : V →L[ℝ] V | IsCompactOperator T}
    rw [← cl.closure_eq, Metric.mem_closure_iff]
    intro ε he
    obtain ⟨m, hm⟩ := h _ (half_pos he)
    refine ⟨D.comp (trunc m), (trunc_compact m).clm_comp D, ?_⟩
    rw [dist_eq_norm]
    refine lt_of_le_of_lt (ContinuousLinearMap.opNorm_le_of_unit_norm
      (half_pos he).le ?_) (half_lt_self he)
    intro v hv
    change ‖D v - D (trunc m v)‖ ≤ _
    rw [← map_sub]
    have ht : ‖v - trunc m v‖ ≤ 1 := by
      refine (BoundedContinuousFunction.norm_le zero_le_one).mpr fun n => ?_
      rw [sub_apply, trunc_apply]
      split
      · simp
      · rw [sub_zero]
        exact (v.norm_coe_le_norm n).trans hv.le
    have hj := hm (v - trunc m v) ht (fun i hi => by simp [trunc_apply, hi])
    refine (BoundedContinuousFunction.norm_le (half_pos he).le).mpr fun n => ?_
    change ‖B _ n - A _ n‖ ≤ _
    rw [Real.norm_eq_abs, abs_sub_comm]
    exact hj n
  let E := ContinuousLinearEquiv.ofBijective B (LinearMap.ker_eq_bot.mpr hb.1)
    (LinearMap.range_eq_top.mpr hb.2)
  let K := E.symm.toContinuousLinearMap.comp D
  have hk : IsCompactOperator K := compact.clm_comp E.symm.toContinuousLinearMap
  have eq (x : V) : x - K x = E.symm (A x) := by
    change x - E.symm (E x - A x) = _
    rw [map_sub, E.symm_apply_apply, sub_sub_cancel]
  rcases hk.hasEigenvalue_or_mem_resolventSet (one_ne_zero : (1 : ℝ) ≠ 0) with ev | hr
  · obtain ⟨x, hx⟩ := ev.exists_hasEigenvector
    have hx' : K x = x := by simpa using hx.apply_eq_smul
    apply hx.2
    apply ha
    apply E.symm.injective
    rw [← eq, hx', sub_self, map_zero, map_zero]
  rw [spectrum.mem_resolventSet_iff, ContinuousLinearMap.isUnit_iff_bijective] at hr
  refine ha' fun y => ?_
  obtain ⟨x, hx⟩ := hr.2 (E.symm y)
  refine ⟨x, E.symm.injective ?_⟩
  rw [← eq]
  simpa using hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
