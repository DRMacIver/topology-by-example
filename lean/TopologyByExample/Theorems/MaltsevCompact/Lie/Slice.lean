/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Tangent
public import Mathlib.LinearAlgebra.Projection

/-!
# A complementary slice meets the group only at the identity

If the exponential of a sequence of nonzero vectors in the complement
belonged to the group and the vectors tended to zero, a limit direction
would be a unit vector in both the complement and the Lie algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

namespace Closed

variable (S : Closed ι)

/-- Continuous projection onto the Lie algebra. -/
theorem projection : ∃ P : Mat ι →L[ℝ] Mat ι,
    (∀ X, P X ∈ S.alg) ∧ ∀ X ∈ S.alg, P X = X := by
  obtain ⟨W, h⟩ := S.alg.exists_isCompl
  refine ⟨(S.alg.projection W h).toContinuousLinearMap, ?_, ?_⟩
  · intro X
    exact (S.alg.projectionOnto W h X).property
  · exact fun X hX ↦ Submodule.projection_apply_of_mem_left h hX

theorem slice (P : Mat ι →L[ℝ] Mat ι) (hp : ∀ X ∈ S.alg, P X = X) :
    ∀ᶠ X in 𝓝 0, P X = 0 → exp X ∈ S → X = 0 := by
  let : FirstCountableTopology (Mat ι) :=
    inferInstanceAs (FirstCountableTopology (ι → ι → ℂ))
  by_contra! hn
  obtain ⟨X,hX,he⟩ := exists_seq_forall_of_frequently hn
  let a (n : ℕ) := ‖X n‖⁻¹
  have hs (n) : a n • X n ∈ Metric.sphere (0 : Mat ι) 1 := by
    rw [mem_sphere_zero_iff_norm,norm_smul,Real.norm_eq_abs,abs_of_nonneg
      (show 0 ≤ a n from inv_nonneg.mpr (norm_nonneg _))]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr (he n).2.2)
  obtain ⟨Y,hY,φ,hφ,hy⟩ := (isCompact_sphere (0 : Mat ι) 1).tendsto_subseq hs
  have ht : Y ∈ S.alg := S.tangent_of_limit (hX.comp hφ.tendsto_atTop)
    (a := a ∘ φ) hy (Eventually.of_forall fun n ↦ (he (φ n)).2.1)
  have hz : P Y = 0 := by
    refine tendsto_nhds_unique (P.continuous.continuousAt.tendsto.comp hy) ?_
    have h (n) : P (a (φ n) • X (φ n)) = 0 := by rw [map_smul,(he _).1,smul_zero]
    exact tendsto_const_nhds.congr (fun n ↦ (h n).symm)
  exact ne_zero_of_mem_unit_sphere (⟨Y,hY⟩ : ↥(Metric.sphere (0 : Mat ι) 1))
    ((hp Y ht).symm.trans hz)

end Closed

end TopologyByExample.MaltsevCompact.Lie
