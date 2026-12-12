/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCylinders

/-!
# Cylinders over spheres, projective spaces and their products with a circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Cylinders

open CWComplexes CWManifolds


/-- The cylinder on the sphere is not homogeneous. -/
theorem sphere : ¬HomogeneousSpace (EuclSphere 2 × I) := by
  have : CWComplexSpace (EuclSphere 2) := sphere_cwComplexSpace
  have : Nonempty (EuclSphere 2) := Sphere.nonempty
  have : CompactSpace (EuclSphere 2) := Sphere.compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the sphere is not homogeneous. -/
theorem sphereCircle :
    ¬HomogeneousSpace ((Circle × EuclSphere 2) × I) := by
  have : CWComplexSpace (EuclSphere 2) := sphere_cwComplexSpace
  have : Nonempty (EuclSphere 2) := Sphere.nonempty
  have : CompactSpace (EuclSphere 2) := Sphere.compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × EuclSphere 2) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

/-- The cylinder on the three-sphere is not homogeneous. -/
theorem threeSphere : ¬HomogeneousSpace (ThreeSphere × I) := by
  have : CWComplexSpace (ThreeSphere) := threeSphere_cwComplexSpace
  have : Nonempty (ThreeSphere) := inferInstance
  have : CompactSpace (ThreeSphere) := threeSphere_compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the three-sphere is not homogeneous. -/
theorem threeSphereCircle :
    ¬HomogeneousSpace ((Circle × ThreeSphere) × I) := by
  have : CWComplexSpace (ThreeSphere) := threeSphere_cwComplexSpace
  have : Nonempty (ThreeSphere) := inferInstance
  have : CompactSpace (ThreeSphere) := threeSphere_compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × ThreeSphere) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

/-- The cylinder on the real projective plane is not homogeneous. -/
theorem realProjectivePlane : ¬HomogeneousSpace (RealProjectivePlane × I) := by
  have : CWComplexSpace (RealProjectivePlane) := realProjectivePlane_cwComplexSpace
  have : Nonempty (RealProjectivePlane) := RealProjectivePlane.nonempty
  have : CompactSpace (RealProjectivePlane) := RealProjectivePlane.compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the real projective plane is not homogeneous. -/
theorem realProjectivePlaneCircle :
    ¬HomogeneousSpace ((Circle × RealProjectivePlane) × I) := by
  have : CWComplexSpace (RealProjectivePlane) := realProjectivePlane_cwComplexSpace
  have : Nonempty (RealProjectivePlane) := RealProjectivePlane.nonempty
  have : CompactSpace (RealProjectivePlane) := RealProjectivePlane.compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × RealProjectivePlane) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

/-- The cylinder on the real projective three-space is not homogeneous. -/
theorem realProjectiveThreeSpace : ¬HomogeneousSpace (RealProjectiveThreeSpace × I) := by
  have : CWComplexSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_cwComplexSpace
  have : Nonempty (RealProjectiveThreeSpace) := inferInstance
  have : CompactSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_compactSpace
  exact cylinder_not_homogeneous

/-- The cylinder on the circle times the real projective three-space is not homogeneous. -/
theorem realProjectiveThreeSpaceCircle :
    ¬HomogeneousSpace ((Circle × RealProjectiveThreeSpace) × I) := by
  have : CWComplexSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_cwComplexSpace
  have : Nonempty (RealProjectiveThreeSpace) := inferInstance
  have : CompactSpace (RealProjectiveThreeSpace) := realProjectiveThreeSpace_compactSpace
  have : CWComplexSpace Circle := circle_cwComplexSpace
  have : CWComplexSpace (Circle × RealProjectiveThreeSpace) := prod_cwComplex_of_locallyCompact_left
  exact cylinder_not_homogeneous

end TopologyByExample.Cylinders

