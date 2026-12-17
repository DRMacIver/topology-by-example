/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWThetaProductsStick
public import TopologyByExample.Spaces.CWThetaProductsTubes
public import TopologyByExample.Theorems.SparseTwin030
public import TopologyByExample.Theorems.SparseTwin032
public import TopologyByExample.Theorems.SparseTwin033
public import TopologyByExample.Theorems.TinyBundle068

/-!
# Products of graphs with spheres and real projective spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval
open CategoryTheory

namespace TopologyByExample.GraphProducts

open CWComplexes CWManifolds

section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem inj (f : C(X, Y)) (g : C(Y, X)) (he : g.comp f = ContinuousMap.id X) (n : ℕ) :
    Function.Injective (singularHomologyMap ℤ f n).hom := by
  intro x y hxy
  change (𝟙 (SingularHomology ℤ X n)) x = (𝟙 (SingularHomology ℤ X n)) y
  rw [← singularHomologyMap_id, ← he, singularHomologyMap_comp]
  exact congrArg (singularHomologyMap ℤ g n) hxy

/-- A nonzero first homology group injects into the homology of any nonempty product. -/
theorem first [Nonempty Y] (h : ¬TrivialFirstHomologySpace X) :
    ¬TrivialFirstHomologySpace (X × Y) := by
  intro ht
  let f : C(X, X × Y) := ⟨fun x ↦ (x, Classical.arbitrary Y), by fun_prop⟩
  exact h ⟨⟨fun x y ↦ inj f ⟨Prod.fst, continuous_fst⟩ rfl 1 (ht.out.elim _ _)⟩⟩

/-- Torsion in the second factor persists in a nonempty product. -/
theorem torsion [Nonempty X] (h : ¬TorsionFreeHomologySpace Y) :
    ¬TorsionFreeHomologySpace (X × Y) := by
  intro ht
  let f : C(Y, X × Y) := ⟨fun y ↦ (Classical.arbitrary X, y), by fun_prop⟩
  refine h ⟨fun n x k hk hx ↦ inj f ⟨Prod.snd, continuous_snd⟩ rfl n ?_⟩
  rw [map_zero]
  apply ht.out n _ k hk
  rw [← map_nsmul, hx, map_zero]

end

attribute [local instance] FigureEight.cwComplexSpace FigureEight.compactSpace
  FigureEight.torsionFreeHomologySpace RealProjectivePlane.compactSpace
  RealProjectivePlane.nonempty realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace Sphere.compactSpace threeSphere_cwComplexSpace
  threeSphere_compactSpace threeSphere_homogeneous realProjectiveThreeSpace_compactSpace
  realProjectiveThreeSpace_cwComplexSpace realProjectiveThreeSpace_homogeneous
  ThetaGraph.cwComplexSpace unitInterval_cwComplexSpace

local instance : Nonempty (EuclSphere 2) := Sphere.nonempty
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : CWComplexSpace (ThetaGraph × I) := prod_cwComplex_of_locallyCompact_left

namespace Sphere

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (FigureEight × EuclSphere 2) :=
  first FigureEight.not_trivialFirstHomologySpace

/-- Both summands in the sphere product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace (FigureEight × EuclSphere 2) :=
  (Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm _ _)).mpr
    (SphereProd.torsionFree FigureEight 2)

/-- Euler characteristic multiplies under products. -/
theorem euler : ¬EulerCharacteristicZeroSpace (FigureEight × EuclSphere 2) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨FigureEight.not_eulerCharacteristicZeroSpace,
    sphere_not_eulerCharacteristicZero⟩

/-- The product retains the branch of the figure-eight. -/
theorem nonhomogeneous : ¬HomogeneousSpace (FigureEight × EuclSphere 2) :=
  figureEight_prod_not_homogeneous

end Sphere

namespace ThreeSphere

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (FigureEight × ThreeSphere) :=
  first FigureEight.not_trivialFirstHomologySpace

/-- Both summands in the sphere product splitting are torsion-free. -/
theorem homology : TorsionFreeHomologySpace (FigureEight × ThreeSphere) :=
  (Homeomorph.torsionFreeHomologySpace_iff ((Homeomorph.prodComm _ _).trans
    (threeSphereHomeomorphEuclSphere3.prodCongr (Homeomorph.refl FigureEight)))).mpr
    (SphereProd.torsionFree FigureEight 3)

/-- Euler characteristic multiplies under products. -/
theorem euler : EulerCharacteristicZeroSpace (FigureEight × ThreeSphere) := by
  rw [prod_euler_iff]
  exact Or.inr threeSphere_eulerCharacteristicZero

/-- The product retains the branch of the figure-eight. -/
theorem nonhomogeneous : ¬HomogeneousSpace (FigureEight × ThreeSphere) :=
  figureEight_prod_not_homogeneous

end ThreeSphere

namespace RealProjectivePlane

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace ((ThetaGraph × I) × RealProjectivePlane) :=
  first (fun h ↦ GraphStick.Cylinder.first (cwStick_trivialFirstHomology_iff.mpr h))

/-- The second factor contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace ((ThetaGraph × I) × RealProjectivePlane) :=
  torsion realProjectivePlane_not_torsionFreeHomology

/-- Euler characteristic multiplies under products. -/
theorem euler : ¬EulerCharacteristicZeroSpace ((ThetaGraph × I) × RealProjectivePlane) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨fun h ↦ GraphStick.Cylinder.euler (cwStick_eulerCharacteristicZero_iff.mpr h),
    realProjectivePlane_not_eulerCharacteristicZero⟩

/-- The product is itself a cylinder. -/
theorem nonhomogeneous : ¬HomogeneousSpace ((ThetaGraph × I) × RealProjectivePlane) :=
  by
    have : CWComplexSpace (ThetaGraph × RealProjectivePlane) :=
      prod_cwComplex_of_locallyCompact_left
    let e : ((ThetaGraph × I) × RealProjectivePlane) ≃ₜ ((ThetaGraph × RealProjectivePlane) × I) :=
      (Homeomorph.prodAssoc _ _ _).trans
        (((Homeomorph.refl ThetaGraph).prodCongr (Homeomorph.prodComm _ _)).trans
          (Homeomorph.prodAssoc _ _ _).symm)
    exact fun h ↦ cylinder_not_homogeneous ((Homeomorph.homogeneousSpace_iff e).mp h)

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- The projection to the graph product has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (FigureEight × RealProjectiveThreeSpace) :=
  first FigureEight.not_trivialFirstHomologySpace

/-- The second factor contributes torsion. -/
theorem homology : ¬TorsionFreeHomologySpace (FigureEight × RealProjectiveThreeSpace) :=
  torsion realProjectiveThreeSpace_not_torsionFreeHomology

/-- Euler characteristic multiplies under products. -/
theorem euler : EulerCharacteristicZeroSpace (FigureEight × RealProjectiveThreeSpace) := by
  rw [prod_euler_iff]
  exact Or.inr realProjectiveThreeSpace_eulerCharacteristicZero

/-- The product retains the branch of the figure-eight. -/
theorem nonhomogeneous : ¬HomogeneousSpace (FigureEight × RealProjectiveThreeSpace) :=
  figureEight_prod_not_homogeneous

end RealProjectiveThreeSpace

end TopologyByExample.GraphProducts
