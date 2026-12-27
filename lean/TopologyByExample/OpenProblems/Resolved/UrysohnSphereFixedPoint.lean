/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.Theorems.UrysohnSphere.FixedPoint

/-!
# Pestov's Question 14

Identify the given presentation of the group with the group of isometric equivalences.
The fixed point theorem uses only the algebraic action and continuity in the space variable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UrysohnSphereFixedPoint

/-- The discrete isometry group of the Urysohn sphere has the fixed point property on
nonempty compact metrizable spaces (TBE-OP-1977). -/
theorem proved : Opit2Ch38To55.PestovDiscreteUrysohnSphereIsometryFixedPointMetricCompacta := by
  intro U d hU G _ e _ hm X t a _ _ _ hc he ha
  let E : G ≃* (U ≃ᵢ U) :=
    { toFun := fun g ↦ ⟨Equiv.ofBijective (e g).val (e g).property.1, (e g).property.2⟩
      invFun := fun k ↦ e.symm ⟨k, k.bijective, k.isometry⟩
      left_inv := fun g ↦ e.symm_apply_apply g
      right_inv := fun k ↦ by
        apply IsometryEquiv.ext
        intro x
        exact congrArg (fun f ↦ f.val x) (e.apply_symm_apply ⟨k, k.bijective, k.isometry⟩)
      map_mul' := fun g k ↦ IsometryEquiv.ext (hm g k) }
  obtain ⟨x, hx⟩ := Urysohn.Sphere.fixedPoint hU (fun k ↦ a (E.symm k))
    (fun k ↦ hc _) (fun x ↦ by rw [map_one, he]) (fun g k x ↦ by rw [map_mul, ha])
  exact ⟨x, fun g ↦ by simpa only [MulEquiv.symm_apply_apply] using hx (E g)⟩

end TopologyByExample.OpenProblems.Solutions.UrysohnSphereFixedPoint
