/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Quotient
public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Examples

/-!
# Quotients of reflexively representable groups need not be reflexively representable

Problem TBE-OP-1150 (Megrelishvili, Question 6.12 in *Open Problems in Topology II*) asks whether
every Hausdorff quotient of a reflexively representable Hausdorff topological group is reflexively
representable. Ferri and Galindo answered in the negative (Remark 2.5 of their paper): `c₀` is a
quotient of `ℓ₁`, which is reflexively representable, but `c₀` is not. We take for the group the
finitely supported functions on the unit sphere of `c₀` with the `ℓ₁` topology, which is
reflexively representable through the positive definite function `exp (-‖·‖₁)`
(`isReflexivelyRep_expL1Group`), and for the quotient map `x ↦ ∑ₛ x s • s` (`sphereSum`).

## Main result

* `disproved`: the negation of the problem.

Ferri and Galindo's paper (Studia Math. 193 (2009), 99–108) was read directly in writing this
file; the general machinery it rests on is in `ReflexiveRepresentability/`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function
open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1150

/-- **TBE-OP-1150** fails: `c₀` is a non-reflexively-representable quotient of a reflexively
representable group (Ferri and Galindo). -/
theorem disproved : ¬ MegrelishviliReflexivelyRepresentableClosedUnderQuotients := fun h =>
  not_isReflexivelyRep_multiplicative_cZero <|
    h (Multiplicative (ExpL1Group (Metric.sphere (0 : cZeroSubmodule) 1)))
      (Multiplicative cZeroSubmodule) (AddMonoidHom.toMultiplicative (sphereSum _))
      inferInstance inferInstance (ExpL1Group.isReflexivelyRep_expL1Group _) inferInstance
      inferInstance (continuous_ofAdd.comp (continuous_sphereSum.comp continuous_toAdd))
      (Homeomorph.ofAdd.isOpenMap.comp (isOpenMap_sphereSum.comp
        Homeomorph.ofAdd.symm.isOpenMap))
      (Multiplicative.ofAdd.surjective.comp (surjective_sphereSum.comp
        Multiplicative.toAdd.surjective))

end TopologyByExample.OpenProblems.Solutions.TbeOp1150
