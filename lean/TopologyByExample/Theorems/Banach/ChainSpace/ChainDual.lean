/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.ChainTail
public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
import TopologyByExample.Theorems.Banach.Reflexivity.Goldstine
import Mathlib.Topology.Algebra.InfiniteSum.Module

/-!
# Reflexivity from tail estimates in the chain norm

A functional almost attaining its norm on finitely many coordinates
must be small off them, by the disjoint support estimate. Thus the
coordinate functionals span a dense subspace of the dual. Goldstine's
theorem puts the coordinates of each bidual vector in the chain space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Filter Topology NormedSpace

namespace TopologyByExample.Banach.ChainSpace

variable {I : Type*} [PartialOrder I]

/-- A quantitative dual estimate from a near-maximizer. -/
theorem norm_sub_truncateDual_le (f : StrongDual ℝ (ChainSpace I)) {t : ℝ} (ht : 0 < t)
    {x : ChainSpace I} (hx : ‖x‖ ≤ 1) {s : Finset I} (hs : ‖f‖ - t ^ 2 < f (truncate s x)) :
    ‖f - truncateDual s f‖ ≤ (‖f‖ + 1) * t := by
  classical
  apply dual_norm_le_of_forall_le
  intro y hy
  have hv : ‖t • (y - truncate s y)‖ ≤ t := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos ht]
    exact mul_le_of_le_one_right ht.le ((norm_sub_truncate_le ..).trans hy)
  have hu := (norm_truncate_le s x).trans hx
  have hd : ‖truncate s x + t • (y - truncate s y)‖ ≤ 1 + t ^ 2 := by
    refine le_of_sq_le_sq ((norm_add_sq_le ?_).trans ?_) (by positivity)
    · intro i
      by_cases hi : i ∈ s <;> simp [hi]
    · calc
        _ ≤ 1 ^ 2 + t ^ 2 := by gcongr
        _ ≤ (1 + t ^ 2) ^ 2 := by nlinarith [sq_nonneg (t ^ 2)]
  have he := (le_abs_self _).trans ((f.le_opNorm _).trans
    (mul_le_mul_of_nonneg_left hd (norm_nonneg _)))
  rw [map_add, map_smul, smul_eq_mul, map_sub] at he
  rw [_root_.sub_apply, truncateDual_apply]
  apply le_of_mul_le_mul_left _ ht
  linarith

/-- If finite coordinate projections converge on the space, the transposed
projections also converge in norm on the dual. -/
theorem tendsto_truncateDual (h : ∀ x : ChainSpace I, SmallTails x univ)
    (f : StrongDual ℝ (ChainSpace I)) :
    Tendsto (fun s ↦ truncateDual s f) atTop (𝓝 f) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let t := ε / 2 / (‖f‖ + 1)
  have ht : 0 < t := by unfold t; positivity
  obtain ⟨x, hx, hfx⟩ := exists_lt_dual_apply f (sub_lt_self _ (pow_pos ht 2))
  have he := (f.continuous.tendsto x).comp (h x).tendsto_truncate
  filter_upwards [he.eventually (lt_mem_nhds hfx)] with s hs
  rw [dist_comm, dist_eq_norm]
  refine (norm_sub_truncateDual_le f ht hx hs).trans_lt ?_
  rw [mul_div_cancel₀ _ (by positivity : ‖f‖ + 1 ≠ 0)]
  exact half_lt_self hε

/-- In the presence of small tails, the dual also has an unconditional
coordinate expansion. -/
theorem hasSum_dual (h : ∀ x : ChainSpace I, SmallTails x univ)
    (f : StrongDual ℝ (ChainSpace I)) :
    HasSum (fun i ↦ f (single i) • eval i) f :=
  tendsto_truncateDual h f

/-- The coordinates of a bidual vector in the unit ball satisfy all finite
chain constraints by weak-star density. -/
theorem sum_sq_eval_le (Φ : StrongDual ℝ (StrongDual ℝ (ChainSpace I))) (hΦ : ‖Φ‖ ≤ 1)
    {s : Finset I} (hs : IsChain (· ≤ ·) (s : Set I)) : ∑ i ∈ s, Φ (eval i) ^ 2 ≤ 1 := by
  let A : Set (WeakDual ℝ (StrongDual ℝ (ChainSpace I))) :=
    {p | ∑ i ∈ s, p (eval i) ^ 2 ≤ 1}
  have hc : IsClosed A := isClosed_le
    (continuous_finsetSum _ fun i _ ↦ (WeakDual.continuous_eval continuous_id (eval i)).pow 2)
    continuous_const
  refine show Φ.toWeakDual ∈ A from closure_minimal ?_ hc (goldstine Φ hΦ)
  rintro _ ⟨x, hx, rfl⟩
  rw [mem_closedBall_zero_iff] at hx
  have he := (sum_sq_le x hs).trans (pow_le_pow_left₀ (norm_nonneg x) hx 2)
  rw [one_pow] at he
  exact he

/-- The chain space is reflexive provided all its vectors have uniformly
small tails on finite chains. -/
theorem isReflexive_of_smallTails (h : ∀ x : ChainSpace I, SmallTails x univ) :
    IsReflexive (ChainSpace I) := by
  apply isReflexive_of_unitBall
  intro Φ hΦ
  let x := ofBound (fun i ↦ Φ (eval i)) 1 fun _ hs ↦ sum_sq_eval_le Φ hΦ hs
  refine ⟨x, ContinuousLinearMap.ext fun f ↦ ?_⟩
  have hf := hasSum_dual h f
  have he (i : I) : inclusionInDoubleDual ℝ (ChainSpace I) x (eval i) = Φ (eval i) := rfl
  have h₁ := hf.mapL (inclusionInDoubleDual ℝ (ChainSpace I) x)
  have h₂ := hf.mapL Φ
  simp only [map_smul, he] at h₁ h₂
  exact h₁.unique h₂

end TopologyByExample.Banach.ChainSpace
