/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpSeparable

/-!
# Changing the domain of a pointwise function space by a homeomorphism

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Pullback along a homeomorphism identifies the pointwise function spaces. -/
def precompHomeomorph (e : X ≃ₜ Z) :
    PointwiseFunctionSpace Z Y ≃ₜ PointwiseFunctionSpace X Y where
  toFun := precomp e.toContinuousMap
  invFun := precomp e.symm.toContinuousMap
  left_inv f := isEmbedding_toFun.injective (funext fun z ↦
    congrArg f.toFun (e.apply_symm_apply z))
  right_inv f := isEmbedding_toFun.injective (funext fun x ↦
    congrArg f.toFun (e.symm_apply_apply x))
  continuous_toFun := continuous_precomp _
  continuous_invFun := continuous_precomp _

/-- Existence form of change of domain. -/
theorem congr_domain (h : Nonempty (X ≃ₜ Z)) :
    Nonempty (PointwiseFunctionSpace Z Y ≃ₜ PointwiseFunctionSpace X Y) :=
  h.map precompHomeomorph

end TopologyByExample.PointwiseFunctionSpace
