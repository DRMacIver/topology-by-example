/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.CpTightness
import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Restriction across the first uncountable ordinal

Every continuous real function on the countable ordinals extends uniquely over
the endpoint. Restriction is a continuous bijection, but the two pointwise
function spaces have different tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CpOrdinal

open PointwiseFunctionSpace

/-- Restriction to the countable ordinals. -/
def restrict : PointwiseFunctionSpace (OnePoint OmegaOne) ℝ → PointwiseFunctionSpace OmegaOne ℝ :=
  fun f ↦ ⟨⟨fun x ↦ f.toFun x, f.toContinuousMap.continuous.comp OnePoint.continuous_coe⟩⟩

/-- Restriction is a continuous bijection between two nonhomeomorphic spaces. -/
theorem restriction :
    Continuous restrict ∧ Function.Bijective restrict ∧
      ¬Nonempty (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ ≃ₜ
        PointwiseFunctionSpace OmegaOne ℝ) := by
  refine ⟨continuous_induced_rng.mpr
      (continuous_pi fun x ↦ continuous_eval (x : OnePoint OmegaOne)),
    ⟨fun f g he ↦ ?_, fun f ↦ ?_⟩, ?_⟩
  · apply isEmbedding_toFun.injective
    exact OnePoint.denseRange_coe.equalizer f.toContinuousMap.continuous
      g.toContinuousMap.continuous (congrArg toFun he)
  · obtain ⟨a, ha⟩ := OmegaOnePlusOne.exists_forall_ge_apply_eq f.toContinuousMap.continuous
    have ht : Tendsto f.toFun atTop (𝓝 (f.toFun a)) :=
      tendsto_const_nhds.congr' ((eventually_ge_atTop a).mono fun x hx ↦ (ha x hx).symm)
    refine ⟨⟨OnePoint.continuousMapMk f.toContinuousMap (f.toFun a)
      (ht.mono_left OmegaOnePlusOne.coclosedCompact_le_atTop)⟩, ?_⟩
    exact isEmbedding_toFun.injective rfl
  · rintro ⟨e⟩
    have ht : CountablyTightSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) :=
      countablyTight_iff_lindelof_fin.mpr fun _ ↦ inferInstance
    have hp := countablyTight_iff_lindelof_fin.mp ((Homeomorph.countablyTightSpace_iff e).mp ht)
    exact OmegaOne.not_lindelofSpace
      ((Homeomorph.lindelofSpace_iff (Homeomorph.funUnique (Fin 1) OmegaOne)).mp (hp 1))

end TopologyByExample.CpOrdinal
