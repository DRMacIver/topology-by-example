/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.Complex
public import TopologyByExample.Spaces.Trifold.Automorphism
public import TopologyByExample.Spaces.MarkedTriangle.HomeoLift
public import TopologyByExample.Theorems.AsphericalMaps.Equivariance
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rigidity up to homotopy of the triple quotient

Every homeomorphism lifts with the same equivariance as some
covering transformation. The two lifts give homotopic maps
downstairs by the comparison theorem for aspherical spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open CWComplexes

attribute [local instance] compact cw t2 contractible locallyPathConnected

theorem self (f : Space ≃ₜ Space) : f.toContinuousMap.Homotopic (ContinuousMap.id Space) := by
  obtain ⟨A, a, ha, he⟩ := lift_with_automorphism covering f
  obtain ⟨u, hu⟩ := automorphism_inner a
  let B : C(Cover, Cover) := ⟨fun x ↦ u • x, continuous_const_smul u⟩
  refine CoverComparison.homotopic_of_lifts covering covering a.toMonoidHom _ _
    A B he ?_ ha (fun _ ↦ covering.map_smul u)
  intro g x
  change u • g • x = a g • u • x
  rw [hu, ← mul_smul, ← mul_smul, inv_mul_cancel_right]

assert_standard_axioms self

end TopologyByExample.TriangleGroups.Trifold
