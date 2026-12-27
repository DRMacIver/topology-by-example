/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.LocalExp
public import Mathlib.Analysis.Calculus.Deriv.Slope
public import Mathlib.Analysis.Calculus.Deriv.Comp
public import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.Linarith

/-!
# The Lie algebra of a closed matrix group

The limit of rescaled small exponents whose exponentials are in the
group generates a one-parameter subgroup. Round the scalar to an integer
and use closedness. In particular all curve velocities at the identity
qualify, which proves closure under addition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem integer_scale {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {α : Type*} {l : Filter α} {X : α → E} {a : α → ℝ} {Y : E}
    (hx : Tendsto X l (𝓝 0)) (ha : Tendsto (fun i ↦ a i • X i) l (𝓝 Y)) (t : ℝ) :
    Tendsto (fun i ↦ (⌊t * a i⌋ : ℝ) • X i) l (𝓝 (t • Y)) := by
  have h : Tendsto (fun i ↦ (t * a i - (⌊t * a i⌋ : ℝ)) • X i) l (𝓝 0) := by
    apply squeeze_zero_norm (a := fun i ↦ ‖X i‖)
    · intro i
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr (Int.floor_le _))]
      exact mul_le_of_le_one_left (norm_nonneg _) (by linarith [Int.lt_floor_add_one (t * a i)])
    · simpa using hx.norm
  simpa only [smul_smul, sub_smul, sub_sub_cancel, sub_zero] using! (ha.const_smul t).sub h

namespace Closed

variable (S : Closed ι)

theorem tangent_of_limit {α : Type*} {l : Filter α} [l.NeBot] {X : α → Mat ι}
    {a : α → ℝ} {Y : Mat ι} (hx : Tendsto X l (𝓝 0))
    (ha : Tendsto (fun i ↦ a i • X i) l (𝓝 Y)) (h : ∀ᶠ i in l, exp (X i) ∈ S) :
    S.Tangent Y := by
  intro t
  exact S.isClosed.mem_of_tendsto
    (continuous_matrix_exp.continuousAt.tendsto.comp (integer_scale hx ha t))
    (h.mono fun i hi ↦ S.exp_int hi _)

theorem tangent_of_deriv {f : ℝ → Mat ι} {X : Mat ι}
    (hf : HasDerivAt f X 0) (h₀ : f 0 = 1) (h : ∀ᶠ t in 𝓝 0, f t ∈ S) :
    S.Tangent X := by
  have ht : Tendsto f (𝓝[≠] 0) (𝓝 1) := h₀ ▸ hf.continuousAt.tendsto.mono_left
    nhdsWithin_le_nhds
  have hd : HasDerivAt (localLog ∘ f) X 0 :=
    derivative_log.hasFDerivAt.comp_hasDerivAt_of_eq 0 hf h₀.symm
  have hs : Tendsto (fun t ↦ t⁻¹ • localLog (f t)) (𝓝[≠] (0 : ℝ)) (𝓝 X) := by
    simpa only [Function.comp_apply,zero_add,h₀,log_one,sub_zero] using! hd.tendsto_slope_zero
  refine S.tangent_of_limit (log_tendsto.comp ht) (a := fun t ↦ t⁻¹) hs ?_
  filter_upwards [ht.eventually exp_log,h.filter_mono nhdsWithin_le_nhds] with t he hm
  exact he.symm ▸ hm

theorem tangent_add {X Y : Mat ι} (h : S.Tangent X) (k : S.Tangent Y) :
    S.Tangent (X + Y) := by
  refine S.tangent_of_deriv (f := fun t ↦ exp (t • X) * exp (t • Y)) ?_
    (by simp) (Eventually.of_forall fun t ↦ S.mul (h t) (k t))
  simpa using! (curve_deriv X).mul (curve_deriv Y)

/-- The real Lie algebra, defined by one-parameter subgroups. -/
def alg : Submodule ℝ (Mat ι) where
  carrier := {X | S.Tangent X}
  zero_mem' := S.tangent_zero
  add_mem' := S.tangent_add
  smul_mem' := fun r _ h ↦ S.tangent_smul h r

theorem exp_smul_mem {X : Mat ι} (hx : X ∈ S.alg) (t : ℝ) : exp (t • X) ∈ S :=
  (show S.Tangent X from hx) t

theorem exp_mem {X : Mat ι} (hx : X ∈ S.alg) : exp X ∈ S := by
  simpa only [one_smul] using S.exp_smul_mem hx 1

end Closed

end TopologyByExample.MaltsevCompact.Lie
