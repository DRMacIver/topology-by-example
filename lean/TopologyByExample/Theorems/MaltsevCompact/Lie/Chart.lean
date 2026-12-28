/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Slice
public import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# Local exponential description of closed matrix groups

Exponentiate a vector projected to the Lie algebra and the remainder,
then multiply. The derivative is the identity, so this reaches a full
neighborhood of the identity. Membership in the group forces the
remainder to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem projected_deriv (P : Mat ι →L[ℝ] Mat ι) :
    HasStrictFDerivAt (fun X ↦ exp (P X)) P 0 := by
  have h : HasStrictFDerivAt (exp : Mat ι → Mat ι) (1 : Mat ι →L[ℝ] Mat ι) (P 0) := by
    rw [map_zero]
    exact derivative_exp
  simpa using! h.comp (0 : Mat ι) (P.hasStrictFDerivAt (x := 0))

theorem splitting (P : Mat ι →L[ℝ] Mat ι) :
    map (fun X ↦ exp (P X) * exp (X - P X)) (𝓝 0) = 𝓝 (1 : Mat ι) := by
  let f := fun X ↦ exp (P X) * exp (X - P X)
  have h : HasStrictFDerivAt f
      ((ContinuousLinearEquiv.refl ℝ (Mat ι)) : Mat ι →L[ℝ] Mat ι) 0 := by
    have he := (projected_deriv P).mul' (projected_deriv (1 - P))
    convert! he using 1
    refine ContinuousLinearMap.ext fun X ↦ ?_
    change X = exp (P 0) * (X - P X) + P X * exp ((1 - P : Mat ι →L[ℝ] Mat ι) 0)
    rw [map_zero,map_zero,exp_zero,one_mul,mul_one,sub_add_cancel]
  have hf : f 0 = 1 := by simp [f]
  exact h.map_nhds_eq_of_equiv.trans (congrArg nhds hf)

namespace Closed

variable (S : Closed ι)

theorem local_mem : ∀ᶠ g : Mat ι in 𝓝 1, g ∈ S → localLog g ∈ S.alg := by
  obtain ⟨P,hm,hp⟩ := S.projection
  have h₁ : Tendsto P (𝓝 0) (𝓝 0) := by
    simpa using! P.continuous.continuousAt.tendsto (x := 0)
  have h₂ : Tendsto (fun X ↦ X - P X) (𝓝 0) (𝓝 0) := by
    simpa using! tendsto_id.sub h₁
  rw [← splitting P, eventually_map]
  filter_upwards [h₁.eventually log_exp,h₂.eventually (S.slice P hp)] with X he hs hg
  have hk : exp (X - P X) ∈ S := by
    have h := S.mul (S.exp_neg_mem (S.exp_mem (hm X))) hg
    rwa [← mul_assoc, exp_neg_mul, one_mul] at h
  have hz := hs (by rw [map_sub,hp _ (hm _),sub_self]) hk
  rw [hz,exp_zero,mul_one,he]
  exact hm X

theorem generates_near :
    ∀ᶠ g : Mat ι in 𝓝 1, g ∈ S → ∃ X ∈ S.alg, exp X = g := by
  filter_upwards [S.local_mem,exp_log] with g hm he hg
  exact ⟨_,hm hg,he⟩

end Closed

end TopologyByExample.MaltsevCompact.Lie
