/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.DFinsupp
import Mathlib.Tactic.TypeStar

/-!
# Coefficients for the Hopf algebra argument

The acyclic models and tensor constructions work over a commutative ring.
A choice of field for the Hopf algebra argument also supplies this ring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

/-- The coefficient field used throughout a graded chain calculation. -/
class Coefficients where
  /-- Underlying type. -/
  k : Type
  /-- Field operations. -/
  field : Field k

attribute [instance_reducible, instance] Coefficients.field

/-- The ring used by the graded chain constructions. -/
class ChainCoefficients where
  /-- Underlying type. -/
  k : Type
  /-- Ring operations. -/
  ring : CommRing k

attribute [instance_reducible, instance] ChainCoefficients.ring

/-- The ring selected by the chain coefficient instance. -/
scoped notation "𝕜" => ChainCoefficients.k

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

instance [Coefficients] : ChainCoefficients := ⟨Coefficients.k, inferInstance⟩

instance [Coefficients] : Field 𝕜 := Coefficients.field

variable [ChainCoefficients]

/-- Extend a function on basis elements by linearity. -/
def extend {I V : Type*} [AddCommGroup V] [Module 𝕜 V] (f : I → V) :
    (I →₀ 𝕜) →ₗ[𝕜] V :=
  Finsupp.lsum 𝕜 fun i ↦ (LinearMap.id : 𝕜 →ₗ[𝕜] 𝕜).smulRight (f i)

@[simp]
theorem extend_single {I V : Type*} [AddCommGroup V] [Module 𝕜 V] (f : I → V)
    (i : I) (c : 𝕜) : extend f (Finsupp.single i c) = c • f i := by
  simp only [extend, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

end TopologyByExample.CWComplexes.Hopf
