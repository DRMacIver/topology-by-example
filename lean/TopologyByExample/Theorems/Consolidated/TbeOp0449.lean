/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Operator.Basic
public import Mathlib.Analysis.Normed.Operator.Compact.FredholmAlternative
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TbeOp0449`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0449/Rows.lean
section _Consolidated_001

/-!
# Bounded operators from finitely supported rows

Uniform bounds on the sums of absolute values of the entries make a matrix with
finite rows act continuously on bounded real functions with the supremum norm.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

variable {α β : Type} [TopologicalSpace α]
  [TopologicalSpace β] [DiscreteTopology β]
  (a : β → α →₀ ℝ)
  (h : ∃ C : ℝ, ∀ i, ∑ j ∈ (a i).support, |a i j| ≤ C)

open BoundedContinuousFunction

omit [TopologicalSpace β] [DiscreteTopology β] in
theorem row_norm_bound (v : α →ᵇ ℝ) (i : β) :
    ‖∑ j ∈ (a i).support, a i j * v j‖ ≤ |h.choose| * ‖v‖ := by
  apply (norm_sum_le _ _).trans
  calc
    _ ≤ ∑ j ∈ (a i).support, |a i j| * ‖v‖ := by
      refine Finset.sum_le_sum fun j _ => ?_
      rw [norm_mul, Real.norm_eq_abs]
      exact mul_le_mul_of_nonneg_left (v.norm_coe_le_norm j) (abs_nonneg _)
    _ ≤ _ := by
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right ((h.choose_spec i).trans (le_abs_self _)) (norm_nonneg _)

/-- The image of a bounded vector under a matrix with finite rows. -/
def rowAction (h : ∃ C : ℝ, ∀ i, ∑ j ∈ (a i).support, |a i j| ≤ C)
    (v : α →ᵇ ℝ) : β →ᵇ ℝ :=
  mkOfBound ⟨fun i => ∑ j ∈ (a i).support, a i j * v j, continuous_of_discreteTopology⟩
    (|h.choose| * ‖v‖ + |h.choose| * ‖v‖) fun i k =>
    (dist_le_norm_add_norm _ _).trans
      (add_le_add (row_norm_bound a h v i) (row_norm_bound a h v k))

/-- A row-finite matrix with uniformly bounded absolute row sums, as an operator. -/
def rows (h : ∃ C : ℝ, ∀ i, ∑ j ∈ (a i).support, |a i j| ≤ C) :
    (α →ᵇ ℝ) →L[ℝ] (β →ᵇ ℝ) := by
  let T : (α →ᵇ ℝ) →ₗ[ℝ] (β →ᵇ ℝ) :=
    { toFun := rowAction a h
      map_add' := fun v w => by
        ext i
        change (∑ j ∈ (a i).support, a i j * (v j + w j)) =
          (∑ j ∈ (a i).support, a i j * v j) + ∑ j ∈ (a i).support, a i j * w j
        simp only [mul_add, Finset.sum_add_distrib]
      map_smul' := fun c v => by
        ext i
        change (∑ j ∈ (a i).support, a i j * (c * v j)) =
          c * ∑ j ∈ (a i).support, a i j * v j
        simp only [Finset.mul_sum, mul_left_comm c] }
  exact T.mkContinuous |h.choose| fun v =>
    (BoundedContinuousFunction.norm_le (mul_nonneg (abs_nonneg _) (norm_nonneg _))).mpr
      (row_norm_bound a h v)

theorem rows_apply (v : α →ᵇ ℝ) (i : β) :
    rows a h v i = ∑ j ∈ (a i).support, a i j * v j := rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp0449

end
end _Consolidated_001

-- Source: TbeOp0449/Operator.lean
section _Consolidated_002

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

end
end _Consolidated_002
