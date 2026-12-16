/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastChangeOverlap
public import TopologyByExample.Wip.FiniteT0FastProductLoops
public import TopologyByExample.Wip.FiniteT0FastFreeSeam
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0ReductionAsphericalHomology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Replacing a torus by its generating circles

Glue the two products of the Higman space and a circle along a torus,
then along just the axes. The resulting spaces have the same fundamental
group. The full model is aspherical of Euler characteristic zero, so
any acyclic model of this group fails to be aspherical.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Punctured

open Function Set Pi1Cert Pi1Cert.Examples HigmanAspherical PerfectWedge CWComplexes FiniteT0

/-- The four-point circle used in both products. -/
abbrev Circle := circle4Code.Space
/-- The acyclic aspherical Higman model. -/
abbrev H := hopCode.Space

/-- The chosen minimal point of the circle. -/
@[expose] def o : Circle := ⟨0, by decide⟩
/-- The union of the two coordinate circles through the base point. -/
abbrev W := ↥(axes o o)
/-- The intersection of the two axes. -/
@[expose] def point : W := ⟨(o, o), Or.inl rfl⟩

/-- The two generating circles in the torus. -/
@[expose] def inclusion : W →o Circle × Circle := ⟨Subtype.val, fun _ _ h ↦ h⟩

local instance : PathConnectedSpace Circle := circle4_pathConnectedSpace

theorem axes_connected : PathConnectedSpace W := by
  have eq : axes o o = (univ ×ˢ {o}) ∪ ({o} ×ˢ univ) := by
    ext z
    simp [axes]
  unfold W
  rw [eq, ← isPathConnected_iff_pathConnectedSpace]
  exact (isPathConnected_univ.prod (isPathConnected_singleton o)).union
    ((isPathConnected_singleton o).prod isPathConnected_univ) ⟨(o, o), ⟨trivial, rfl⟩, rfl, trivial⟩

private theorem onto : Surjective (FundamentalGroup.map (continuousMap inclusion) point) := by
  let i : C(Circle, W) := ⟨fun x ↦ ⟨(x, o), Or.inl rfl⟩,
    (continuous_id.prodMk continuous_const).subtype_mk _⟩
  let j : C(Circle, W) := ⟨fun y ↦ ⟨(o, y), Or.inr rfl⟩,
    (continuous_const.prodMk continuous_id).subtype_mk _⟩
  intro p
  obtain ⟨u, v, rfl⟩ := splitLoops o o p
  refine ⟨FundamentalGroup.map j o v * FundamentalGroup.map i o u, ?_⟩
  refine (map_mul (FundamentalGroup.map (continuousMap inclusion) point) _ _).trans ?_
  refine congrArg₂ (fun a b : FundamentalGroup (Circle × Circle) (o, o) ↦ a * b) ?_ ?_
  · obtain ⟨q⟩ := v
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  · obtain ⟨q⟩ := u
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl

/-- The first circle maps into the Higman model. -/
@[expose] def f := product FreeSeam.attachment (OrderHom.id : Circle →o Circle)

/-- The second circle maps into the Higman model. -/
@[expose] def g := product (OrderHom.id : Circle →o Circle) FreeSeam.attachment

/-- The double cylinder with the whole torus as overlap. -/
abbrev Full := DoubleCylinder f g
/-- The double cylinder with only the axes as overlap. -/
abbrev Model := DoubleCylinder (f.comp inclusion) (g.comp inclusion)

local instance : AsphericalSpace Circle := asphericalSpace_of_heightAtMostOne (by decide +kernel)
local instance : PathConnectedSpace W := axes_connected
local instance : PathConnectedSpace Full := connected f g
local instance : PathConnectedSpace Model := connected _ _

theorem full_aspherical : AsphericalSpace Full := by
  have : AsphericalSpace (H × Circle) := prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩
  have : AsphericalSpace (Circle × H) := prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩
  have : AsphericalSpace (Circle × Circle) := prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩
  have hi : Injective (FundamentalGroup.map
      (continuousMap (OrderHom.id : Circle →o Circle)) o) := by
    have h (p : FundamentalGroup Circle o) :
        FundamentalGroup.map (continuousMap (OrderHom.id : Circle →o Circle)) o p = p := by
      obtain ⟨q⟩ := p
      refine Quotient.inductionOn q fun γ ↦ ?_
      rfl
    exact fun u v e ↦ (h u).symm.trans (e.trans (h v))
  exact aspherical f g (o, o)
    (product_injective _ _ _ _ (FreeSeam.attachment_injective o) hi)
    (product_injective _ _ _ _ hi (FreeSeam.attachment_injective o))

theorem full_euler : eulerNumber Full = 0 := by
  have : AsphericalSpace (H × Circle) := prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩
  have : AsphericalSpace (Circle × H) := prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩
  let x := (FreeSeam.attachment o, o)
  let e := Homeomorph.fundamentalGroupMulEquiv (Homeomorph.prodComm H Circle) x
  have h := eulerNumber_eq_of_aspherical_of_fundamentalGroupMulEquiv
    (regularUniversalCoverOfFiniteT0 x) (regularUniversalCoverOfFiniteT0 _) e
  rw [euler, h, CircleProduct.euler, CircleProduct.euler]
  rfl

/-- Passing to the axes preserves the fundamental group. -/
def same : FundamentalGroup Model (mid point) ≃*
    FundamentalGroup Full (changeOverlap f g inclusion (mid point)) :=
  MulEquiv.ofBijective (FundamentalGroup.map (changeOverlap f g inclusion) (mid point))
    (change_bijective f g inclusion point onto)

assert_standard_axioms full_aspherical
assert_standard_axioms full_euler
assert_standard_axioms same

end TopologyByExample.FinitePoset.DoubleCylinder.Punctured
