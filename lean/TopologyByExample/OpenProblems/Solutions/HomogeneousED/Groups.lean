/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Solutions.HomogeneousED.Homogeneous

/-!
# Groups with continuous left translations are homogeneous

If every left translation `x ↦ g * x` of a group with a topology is continuous, then each left
translation is a homeomorphism (its inverse is the translation by `g⁻¹`), and the translation by
`y * x⁻¹` carries `x` to `y`; so the space is homogeneous. This applies to semitopological,
quasitopological and paratopological groups. Combined with `finite_of_isCompact_of_incomparable`
it gives the group form of Reznichenko's theorem once two Rudin–Keisler incomparable ultrafilters
are available.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.HomogeneousED

open TopologyByExample.OpenProblems

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A group whose left translations are continuous is homogeneous. -/
theorem homogeneous_of_continuous_mul_left (hl : ∀ g : G, Continuous fun x : G ↦ g * x)
    (x y : G) : ∃ h : G ≃ₜ G, h x = y :=
  ⟨{ toFun := fun z ↦ (y * x⁻¹) * z
     invFun := fun z ↦ (y * x⁻¹)⁻¹ * z
     left_inv := fun z ↦ by simp [mul_assoc]
     right_inv := fun z ↦ by simp [mul_assoc]
     continuous_toFun := hl _
     continuous_invFun := hl _ }, by simp⟩

/-- A paratopological group is homogeneous. -/
theorem IsParatopologicalGroup.homogeneous (hG : IsParatopologicalGroup G) (x y : G) :
    ∃ h : G ≃ₜ G, h x = y :=
  homogeneous_of_continuous_mul_left
    (fun _ ↦ hG.comp (continuous_const.prodMk continuous_id)) x y

/-- A quasitopological group is homogeneous. -/
theorem IsQuasitopologicalGroup.homogeneous (hG : IsQuasitopologicalGroup G) (x y : G) :
    ∃ h : G ≃ₜ G, h x = y :=
  homogeneous_of_continuous_mul_left hG.1.1 x y

end TopologyByExample.OpenProblems.Solutions.HomogeneousED
