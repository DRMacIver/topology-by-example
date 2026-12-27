/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Brackets
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic.Linarith

/-!
# The first variation of squared chord length

For unitaries the squared chord length from the identity is affine in
the real trace. Applying opposite infinitesimal translations to two
factors, a minimum forces equal small factors by strict differentiability
of the exponential.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Squared chord length from the identity. -/
def cost (A : Mat ι) := ‖A - 1‖ ^ 2

theorem continuous_cost : Continuous (cost : Mat ι → ℝ) :=
  (continuous_id.sub continuous_const).norm.pow 2

theorem cost_nonneg (A : Mat ι) : 0 ≤ cost A := sq_nonneg _

/-- Real part of the trace, as a continuous real-linear functional. -/
def realTrace : Mat ι →L[ℝ] ℝ :=
  Complex.reCLM.comp (Matrix.traceLinearMap ι ℝ ℂ).toContinuousLinearMap

section

omit [DecidableEq ι]

theorem realTrace_apply (A : Mat ι) : realTrace A = A.trace.re := rfl

theorem realTrace_adjoint (A : Mat ι) : realTrace Aᴴ = realTrace A := by
  rw [realTrace_apply,trace_conjTranspose,realTrace_apply]
  rfl

end

theorem realTrace_norm (A : Mat ι) : realTrace (A * Aᴴ) = ‖A‖ ^ 2 := by
  rw [realTrace_apply,← Matrix.frobenius_norm_sq_eq_trace]
  exact (congrArg Complex.re (Complex.ofReal_pow ‖A‖ 2)).symm

theorem norm_sub_sq (A B : Mat ι) :
    ‖A - B‖ ^ 2 = ‖A‖ ^ 2 + ‖B‖ ^ 2 - 2 * realTrace (A * Bᴴ) := by
  have h : realTrace (B * Aᴴ) = realTrace (A * Bᴴ) := by
    rw [← realTrace_adjoint (A * Bᴴ),conjTranspose_mul,conjTranspose_conjTranspose]
  rw [← realTrace_norm,conjTranspose_sub,sub_mul,mul_sub,mul_sub,map_sub,
    map_sub,map_sub,h,realTrace_norm,realTrace_norm]
  ring

theorem norm_sub_skew (A V : Mat ι) (hv : Vᴴ = -V) (h : realTrace (A * V) = 0) :
    ‖V‖ ≤ ‖A - V‖ := by
  apply le_of_sq_le_sq _ (norm_nonneg _)
  rw [norm_sub_sq,hv,mul_neg,map_neg,h,neg_zero,mul_zero,sub_zero]
  exact le_add_of_nonneg_left (sq_nonneg _)

namespace Closed

variable (S : Closed ι)

theorem cost_eq {g : Mat ι} (hg : g ∈ S) :
    cost g = realTrace (1 : Mat ι) + ‖(1 : Mat ι)‖ ^ 2 - 2 * realTrace g := by
  rw [cost, norm_sub_sq, ← realTrace_norm g, S.right hg, conjTranspose_one,mul_one]

theorem variation {g h V : Mat ι} (hg : g ∈ S) (hh : h ∈ S) (hv : V ∈ S.alg)
    (hmin : ∀ᶠ t : ℝ in 𝓝 0, cost g + cost h ≤
      cost (g * exp (t • V)) + cost (exp (t • -V) * h)) :
    realTrace ((g - h) * V) = 0 := by
  let f := fun t : ℝ ↦ g * exp (t • V) + exp (t • -V) * h
  have hm : IsLocalMax (realTrace ∘ f) 0 := by
    filter_upwards [hmin] with t he
    rw [S.cost_eq hg,S.cost_eq hh,S.cost_eq (S.mul hg (S.exp_smul_mem hv t)),
      S.cost_eq (S.mul (S.exp_smul_mem (S.alg.neg_mem hv) t) hh)] at he
    simp only [Function.comp_apply,f,map_add,zero_smul,exp_zero,mul_one,one_mul]
    linarith
  have hd : HasDerivAt f (g * V + -V * h) 0 :=
    ((curve_deriv V).const_mul g).add ((curve_deriv (-V)).mul_const h)
  have he : realTrace (g * V + -V * h) = 0 :=
    (realTrace.hasFDerivAt.comp_hasDerivAt 0 hd).deriv.symm.trans hm.deriv_eq_zero
  rw [neg_mul, ← sub_eq_add_neg, realTrace_apply, trace_sub, trace_mul_comm V h] at he
  rw [sub_mul, realTrace_apply, trace_sub]
  exact he

theorem close_rigid : ∃ s ∈ 𝓝 (0 : Mat ι), ∀ X ∈ s, ∀ Y ∈ s, X ∈ S.alg → Y ∈ S.alg →
    (∀ᶠ t : ℝ in 𝓝 0, cost (exp X) + cost (exp Y) ≤
      cost (exp X * exp (t • (X - Y))) + cost (exp (t • -(X - Y)) * exp Y)) →
    X = Y := by
  obtain ⟨s,hs,ha⟩ := exp_close (ι := ι)
  refine ⟨s,hs,fun X hx Y hy hX hY hm ↦ ?_⟩
  have hv := S.alg.sub_mem hX hY
  have he := S.variation (S.exp_mem hX) (S.exp_mem hY) hv hm
  have h := (norm_sub_skew _ _ (S.skew hv) he).trans (ha X hx Y hy)
  exact sub_eq_zero.mp (norm_eq_zero.mp (le_antisymm (by linarith) (norm_nonneg _)))

end Closed

end TopologyByExample.MaltsevCompact.Lie
