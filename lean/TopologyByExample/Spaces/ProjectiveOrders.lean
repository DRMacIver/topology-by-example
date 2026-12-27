/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignedSphere
public import TopologyByExample.Theorems.OrderRealizationInvolution
public import TopologyByExample.Spaces.ComplexPlaneQuadratic
public import TopologyByExample.Spaces.RealProjectivePlane

/-!
# Order triangulations of the projective planes

The octahedral sphere gives the real projective plane by dividing by
the antipodal action, and the complex projective plane by taking its
symmetric square. In either case the model is the order of face orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.ProjectiveOrders

open McCord McCord.Realization ComplexPlane

/-- Three pairs of incomparable vertices. -/
abbrev Octahedron := Signed (Fin 3)

/-- The order of antipodal pairs of nonempty faces of the octahedral sphere. -/
abbrev RealPlane := InvolutionOrder (Signed.flip (ι := Fin 3)) Signed.flip_flip

/-- The order of face orbits of the product triangulation under the swap. -/
abbrev ComplexPlaneOrder := SymmetricSquare Octahedron

/-- The quotient of the octahedral sphere by the sign reversal. -/
def realHomeomorph : Realization RealPlane ≃ₜ RealProjectivePlane := by
  have := RealProjectivePlane.t2Space
  let e := Signed.sphereHomeomorph (Fin 3)
  let f : C(Realization Octahedron, RealProjectivePlane) :=
    ⟨RealProjectivePlane.ofSphere ∘ e, RealProjectivePlane.continuous_ofSphere.comp e.continuous⟩
  refine involutionQuotient _ _ f (RealProjectivePlane.surjective_ofSphere.comp e.surjective)
    fun x y ↦ ?_
  change RealProjectivePlane.ofSphere (e x) = RealProjectivePlane.ofSphere (e y) ↔ _
  rw [RealProjectivePlane.ofSphere_eq_iff, e.injective.eq_iff]
  refine or_congr Iff.rfl ?_
  unfold e
  rw [← Signed.sphereHomeomorph_flip y]
  exact ⟨fun h ↦ e.injective (Subtype.ext h), fun h ↦ congrArg (fun z ↦ (e z).val) h⟩

/-- The octahedral sphere viewed as the complex projective line. -/
def lineHomeomorph : Realization Octahedron ≃ₜ Line :=
  (Signed.sphereHomeomorph (Fin 3)).trans line_sphere.some.symm

/-- The symmetric square of the octahedral sphere. -/
def complexHomeomorph : Realization ComplexPlaneOrder ≃ₜ Plane := by
  have := plane_t2
  let e := lineHomeomorph.prodCongr lineHomeomorph
  refine symmetricSquareQuotient (quadratic.comp e.toContinuousMap)
    (quadratic_surjective.comp e.surjective) fun x y ↦ ?_
  change quadratic (e x) = quadratic (e y) ↔ _
  rw [quadratic_eq_iff, e.injective.eq_iff]
  exact or_congr Iff.rfl (show e x = e y.swap ↔ x = y.swap from e.injective.eq_iff)

end TopologyByExample.ProjectiveOrders
