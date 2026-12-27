/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Based

/-!
# Splitting off the value at infinity

The function on the one-point compactification is determined by its value
at infinity and a function vanishing there. The splitting is linear and
continuous in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.BanachCK.C0


universe u v w z

open OnePoint
open scoped ZeroAtInfty

variable {𝕜 X E : Type*} [NontriviallyNormedField 𝕜] [TopologicalSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- Subtract the value at infinity and retain it as the second coordinate. -/
def onePointEquiv : C(OnePoint X, E) ≃L[𝕜] C₀(X, E) × E :=
  ContinuousLinearEquiv.ofContinuousLinearMap
    (based.prod (ContinuousMap.evalCLM 𝕜 ∞))
    (zeroExtension.toContinuousLinearMap.coprod (ContinuousLinearMap.const 𝕜 _))
    (by
      apply ContinuousLinearMap.ext
      rintro ⟨f, a⟩
      change (based (𝕜 := 𝕜) (zeroExtension (𝕜 := 𝕜) f + ContinuousMap.const _ a),
        zeroExtension (𝕜 := 𝕜) f ∞ + a) = (f, a)
      apply Prod.ext
      · apply ZeroAtInftyContinuousMap.ext
        intro x
        simp
      · simp)
    (by
      apply ContinuousLinearMap.ext
      intro f
      change zeroExtension (𝕜 := 𝕜) (based (𝕜 := 𝕜) f) + ContinuousMap.const _ (f ∞) = f
      rw [zeroExtension_based, sub_add_cancel])

/-- The coordinates of a function. -/
theorem onePointEquiv_apply (f : C(OnePoint X, E)) :
    onePointEquiv (𝕜 := 𝕜) f = (based (𝕜 := 𝕜) f, f ∞) := rfl

/-- Reconstruct by adding the constant function. -/
theorem onePointEquiv_symm_apply (f : C₀(X, E)) (a : E) :
    (onePointEquiv (𝕜 := 𝕜)).symm (f, a) =
      zeroExtension (𝕜 := 𝕜) f + ContinuousMap.const _ a := rfl

end TopologyByExample.BanachCK.C0
