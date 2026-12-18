/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Spaces.CWGraphProducts
public import TopologyByExample.Spaces.CWKlein
public import TopologyByExample.Spaces.CWWildTwins
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.LeafBundle003`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWCylinderExamples
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWKleinAttachments
section _Consolidated_002

/-!
# Contractible attachments to the Klein bottle

An attached interval leaves finitely many orbits and an attached oscillating
cylinder gives infinitely many. Attaching two oscillating cylinders on opposite
ends of a prism restores a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWKleinBottle

open CWComplexes Wild GraphStick

attribute [local instance] cwComplexSpace homogeneous nontrivial

theorem cylinder_not_homogeneous : ¬HomogeneousSpace (CWKleinBottle × I) :=
  CWComplexes.cylinder_not_homogeneous

theorem punctured (x : CWKleinBottle) : IsPreconnected ({x}ᶜ : Set CWKleinBottle) := by
  let J := Ico (-1 : ℝ) 1
  let a : J := ⟨0, by norm_num [J]⟩
  let b : J := ⟨-1, by norm_num [J]⟩
  have : Nontrivial J := ⟨a,b, fun h ↦ by
    have he : (0 : ℝ) = -1 := congrArg Subtype.val h
    norm_num at he⟩
  have : PathConnectedSpace J :=
    isPathConnected_iff_pathConnectedSpace.mp ((convex_Ico _ _).isPathConnected ⟨_, a.property⟩)
  let f (p : J × J) := q (p.1,p.2)
  have hc : Continuous f := q_cont.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))
  have he : f '' {(a,a)}ᶜ = {q 0}ᶜ := by
    ext z
    constructor
    · rintro ⟨⟨u,v⟩, h, rfl⟩ hz
      have hp : (u.val,v.val) = (0,0) :=
        square_inj ⟨u.property, v.property⟩ ⟨a.property,a.property⟩ hz
      exact h (Prod.ext (Subtype.ext (congrArg Prod.fst hp)) (Subtype.ext (congrArg Prod.snd hp)))
    · intro hz
      obtain ⟨⟨u,v⟩, ⟨hu,hv⟩, rfl⟩ := square_surj z
      exact ⟨(⟨u,hu⟩,⟨v,hv⟩), fun h ↦ hz (congrArg f (show _ = (a,a) from h)), rfl⟩
  have hp := (prod_compl_singleton_isPreconnected a a).image f hc.continuousOn
  rw [he] at hp
  obtain ⟨φ,rfl⟩ := homogeneous.out (q 0) x
  have hi := hp.image φ φ.continuous.continuousOn
  change IsPreconnected (φ.toEquiv '' _) at hi
  rw [Equiv.image_compl, image_singleton] at hi
  exact hi

private theorem noFpp : ¬FixedPointProperty CWKleinBottle :=
  fun _ ↦ not_hfpp HomeoGroups.fixedPointProperty_hfpp

/-- An interval attached at the image of the origin. -/
abbrev Stick := CWStick CWKleinBottle (q 0)

namespace Stick

theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace
theorem compact : CompactSpace Stick := cwStick_compactSpace
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace (x₀ := q 0)).toPreconnectedSpace
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (punctured _)
theorem fpp : ¬FixedPointProperty Stick := cwStick_not_fixedPointProperty noFpp
theorem not_homogeneous : ¬HomogeneousSpace Stick := cwStick_not_homogeneous (punctured _)
theorem orbits : FinitelyManyOrbitsSpace Stick := by
  have := cw_compact_finiteDimensional (X := CWKleinBottle)
  have := cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous (X := CWKleinBottle)
  exact cwStick_finitelyManyOrbits (punctured _)
theorem asph : AsphericalSpace Stick := cwStick_aspherical_iff.mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr euler
theorem homology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ not_torsionFreeHomology (cwStick_torsionFreeHomology_iff.mp h)
theorem first : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ not_trivialFirstHomology (cwStick_trivialFirstHomology_iff.mp h)

end Stick

/-- A single oscillating cylinder attached at a vertex. -/
abbrev Single := Attach (point CWKleinBottle)

namespace Single

theorem cw : CWComplexSpace Single := attach_cw
theorem compact : CompactSpace Single := attach_compact
theorem connected : PreconnectedSpace Single := attach_connected
theorem hfpp : HomeomorphismFixedPointProperty Single := attach_hfpp punctured
theorem orbits : ¬FinitelyManyOrbitsSpace Single := attach_infinite punctured
theorem fpp : ¬FixedPointProperty Single := attach_noFpp noFpp

theorem asph : AsphericalSpace Single :=
  (asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)).mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Single :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)).mpr euler
theorem homology : ¬TorsionFreeHomologySpace Single :=
  fun h ↦ not_torsionFreeHomology
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)).mp h)
theorem first : ¬TrivialFirstHomologySpace Single :=
  fun h ↦ not_trivialFirstHomology
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv (attachEquiv _)).mp h)

end Single

/-- Two oscillating cylinders attached at opposite prism vertices. -/
abbrev Double := Paired (point CWKleinBottle)

namespace Double

theorem cw : CWComplexSpace Double := paired_cw
theorem compact : CompactSpace Double := paired_compact
theorem connected : PreconnectedSpace Double := paired_connected
theorem hfpp : ¬HomeomorphismFixedPointProperty Double := by
  obtain ⟨g, hg, hi, h₀, h₁⟩ := vertical_motion
  exact paired_motion g hg hi (h₀ _) h₁
theorem orbits : ¬FinitelyManyOrbitsSpace Double := paired_infinite

theorem asph : AsphericalSpace Double :=
  (asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _)).mpr aspherical
theorem eulerZero : EulerCharacteristicZeroSpace Double :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _)).mpr euler
theorem homology : ¬TorsionFreeHomologySpace Double :=
  fun h ↦ not_torsionFreeHomology
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)).mp h)
theorem first : ¬TrivialFirstHomologySpace Double :=
  fun h ↦ not_trivialFirstHomology
    ((trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _)).mp h)

end Double

end TopologyByExample.CWKleinBottle

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWKleinProducts
section _Consolidated_003

/-!
# Products of the Klein bottle and closed surfaces, with and without an attached interval

The products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.KleinProducts

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  CWKleinBottle.homogeneous CWKleinBottle.nontrivial CWKleinBottle.cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (CWKleinBottle × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (CWKleinBottle × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (CWKleinBottle × X) := by
  have : FiniteDimensionalSpace (CWKleinBottle × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

/-- The first factor contributes nontrivial first homology. -/
theorem first [Nonempty X] : ¬TrivialFirstHomologySpace (CWKleinBottle × X) :=
  GraphProducts.first CWKleinBottle.not_trivialFirstHomology

/-- The Klein bottle supplies a class of order two in first homology. -/
theorem torsion [Nonempty X] : ¬TorsionFreeHomologySpace (CWKleinBottle × X) :=
  fun h ↦ GraphProducts.torsion CWKleinBottle.not_torsionFreeHomology
    ((Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm CWKleinBottle X)).mp h)

/-- The Euler characteristic of the Klein bottle vanishes. -/
theorem euler [CWComplexSpace X] [CompactSpace X] :
    EulerCharacteristicZeroSpace (CWKleinBottle × X) :=
  (prod_euler_iff _ _).mpr (.inl CWKleinBottle.euler)

namespace Sphere

/-- The cylinder has distinguishable ends and interior. -/
theorem cylinder : ¬HomogeneousSpace ((CWKleinBottle × EuclSphere 2) × I) :=
  cylinder_not_homogeneous

/-- The first projection has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (CWKleinBottle × EuclSphere 2) := first

/-- The first projection has a section. -/
theorem homology : ¬TorsionFreeHomologySpace (CWKleinBottle × EuclSphere 2) := torsion

/-- Euler characteristic is multiplicative. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (CWKleinBottle × EuclSphere 2) := euler

/-- Attach a closed interval at a vertex of the product. -/
abbrev Stick := CWStick (CWKleinBottle × EuclSphere 2) (GraphStick.point _)

/-- The interval adds a vertex and an edge. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- The interval meets the connected product. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (CWKleinBottle × EuclSphere 2))).toPreconnectedSpace

/-- The first factor has nonabelian fundamental group. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Stick :=
  fun h ↦ CWKleinBottle.nonabelian
    (prod_abelianFundamentalGroup_iff.mp (cwStick_abelianFundamentalGroup_iff.mp h)).1

/-- The fundamental group is that of the Klein bottle. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Stick :=
  cwStick_torsionFreeFundamentalGroup_iff.mpr (prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨CWKleinBottle.torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩)

/-- The sphere contributes nontrivial second homotopy. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).2

/-- The first homology of the product survives. -/
theorem stickFirst : ¬TrivialFirstHomologySpace Stick :=
  fun h ↦ firstHomology (cwStick_trivialFirstHomology_iff.mp h)

/-- The retraction preserves homology. -/
theorem stickHomology : ¬TorsionFreeHomologySpace Stick :=
  fun h ↦ homology (cwStick_torsionFreeHomology_iff.mp h)

/-- The retraction preserves Euler characteristic. -/
theorem stickEuler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map gives a fixed-point-free continuous self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_right
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- The homeomorphism group has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

end Sphere

namespace RealProjectivePlane

/-- The cylinder has distinguishable ends and interior. -/
theorem cylinder : ¬HomogeneousSpace ((CWKleinBottle × RealProjectivePlane) × I) :=
  cylinder_not_homogeneous

/-- The first projection has a section. -/
theorem firstHomology : ¬TrivialFirstHomologySpace (CWKleinBottle × RealProjectivePlane) := first

/-- The first projection has a section. -/
theorem homology : ¬TorsionFreeHomologySpace (CWKleinBottle × RealProjectivePlane) := torsion

/-- Euler characteristic is multiplicative. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (CWKleinBottle × RealProjectivePlane) := euler

end RealProjectivePlane

end TopologyByExample.KleinProducts

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CWSphereManifolds
section _Consolidated_004

/-!
# Products of the two-sphere and closed manifolds, with and without an attached interval

The products are homogeneous. The attached interval leaves homotopy invariants
unchanged but forces every homeomorphism to fix the point of attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.SphereManifolds

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  sphere_cwComplexSpace sphere_simplyConnected Sphere.compactSpace
  threeSphere_nontrivial threeSphere_simplyConnected threeSphere_compactSpace
  threeSphere_homogeneous threeSphere_cwComplexSpace threeSphere_torsionFreeHomology
  realProjectiveThreeSpace_nontrivial realProjectiveThreeSpace_pathConnectedSpace
  realProjectiveThreeSpace_compactSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_cwComplexSpace

local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

variable {X : Type} [TopologicalSpace X]

local instance [CWComplexSpace X] : CWComplexSpace (EuclSphere 2 × X) :=
  prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] : HomogeneousSpace (EuclSphere 2 × X) :=
  PolishSpaces.prod_homogeneous

local instance [HomogeneousSpace X] [CWComplexSpace X] [CompactSpace X] :
    StronglyLocallyHomogeneousSpace (EuclSphere 2 × X) := by
  have : FiniteDimensionalSpace (EuclSphere 2 × X) := cw_compact_finiteDimensional
  exact cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous

namespace ThreeSphere

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (EuclSphere 2 × ThreeSphere) := by
  rw [prod_euler_iff]
  exact Or.inr threeSphere_eulerCharacteristicZero

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × ThreeSphere) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × ThreeSphere) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × ThreeSphere))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- Both spheres have torsion-free integral homology. -/
theorem productHomology : TorsionFreeHomologySpace (EuclSphere 2 × ThreeSphere) :=
  SphereProd.torsionFree ThreeSphere 2

/-- The product is a deformation retract. -/
theorem homology : TorsionFreeHomologySpace Stick :=
  cwStick_torsionFreeHomology_iff.mpr productHomology

/-- Both spheres are simply connected. -/
theorem simply : SimplyConnectedSpace Stick :=
  cwStick_simplyConnected_iff.mpr (prod_simplyConnected_iff.mpr
    ⟨sphere_simplyConnected, threeSphere_simplyConnected⟩)

end ThreeSphere

namespace RealProjectivePlane

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : ¬EulerCharacteristicZeroSpace (EuclSphere 2 × RealProjectivePlane) := by
  rw [prod_euler_iff]
  exact not_or.mpr ⟨sphere_not_eulerCharacteristicZero,
    realProjectivePlane_not_eulerCharacteristicZero⟩

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × RealProjectivePlane) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × RealProjectivePlane) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × RealProjectivePlane))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : ¬EulerCharacteristicZeroSpace Stick :=
  fun h ↦ eulerProduct (cwStick_eulerCharacteristicZero_iff.mp h)

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩)

/-- The fundamental group is finite. -/
theorem finiteGroup : FiniteFundamentalGroupSpace Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr (prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectivePlane_finiteFundamentalGroup⟩)

/-- The second factor contributes torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

end RealProjectivePlane

namespace RealProjectiveThreeSpace

/-- Euler characteristic multiplies under products. -/
theorem eulerProduct : EulerCharacteristicZeroSpace (EuclSphere 2 × RealProjectiveThreeSpace) := by
  rw [prod_euler_iff]
  exact Or.inr realProjectiveThreeSpace_eulerCharacteristicZero

/-- The ends of the cylinder differ from interior points. -/
theorem cylinder : ¬HomogeneousSpace ((EuclSphere 2 × RealProjectiveThreeSpace) × I) :=
  cylinder_not_homogeneous

/-- Attach an interval to a vertex of the product. -/
abbrev Stick := CWStick (EuclSphere 2 × RealProjectiveThreeSpace) (GraphStick.point _)

/-- An interval attached to a vertex gives a CW-complex. -/
theorem cw : CWComplexSpace Stick := cwStick_cwComplexSpace

/-- Both summands are compact. -/
theorem compact : CompactSpace Stick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace Stick :=
  (cwStick_connectedSpace
    (x₀ := GraphStick.point (EuclSphere 2 × RealProjectiveThreeSpace))).toPreconnectedSpace

/-- The sphere has nonzero second homotopy group. -/
theorem asph : ¬AsphericalSpace Stick :=
  fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp (cwStick_aspherical_iff.mp h)).1

/-- A multiplication would induce one on the two-sphere. -/
theorem hspace : ¬AdmitsHSpaceStructure Stick :=
  fun h ↦ sphere_not_hSpace (prod_admitsHSpaceStructure_iff.mp (cwStick_hSpace_imp h)).1

/-- Collapsing the interval preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Stick :=
  cwStick_eulerCharacteristicZero_iff.mpr eulerProduct

/-- The antipodal map of the sphere gives a fixed-point-free self-map. -/
theorem noFpp : ¬FixedPointProperty Stick :=
  cwStick_not_fixedPointProperty (PolishSpaces.prod_not_fixedPointProperty_of_left
    sphere_not_fixedPointProperty)

/-- Every homeomorphism fixes the attachment point. -/
theorem hfpp : HomeomorphismFixedPointProperty Stick :=
  cwStick_homeomorphismFixedPointProperty (prod_compl_singleton_isPreconnected _ _)

/-- The attachment point cannot be sent to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace Stick :=
  cwStick_not_homogeneous (prod_compl_singleton_isPreconnected _ _)

/-- There are finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Stick :=
  cwStick_finitelyManyOrbits (prod_compl_singleton_isPreconnected _ _)

/-- The fundamental group is cyclic of order two. -/
theorem abelian : AbelianFundamentalGroupSpace Stick :=
  cwStick_abelianFundamentalGroup_iff.mpr (prod_abelianFundamentalGroup_iff.mpr
    ⟨simplyConnected_abelianFundamentalGroup, realProjectiveThreeSpace_abelianFundamentalGroup⟩)

/-- The fundamental group is finite. -/
theorem finiteGroup : FiniteFundamentalGroupSpace Stick :=
  cwStick_finiteFundamentalGroup_iff.mpr (prod_finiteFundamentalGroup_iff.mpr
    ⟨simplyConnected_finiteFundamentalGroup, realProjectiveThreeSpace_finiteFundamentalGroup⟩)

/-- The second factor contributes torsion in the fundamental group. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Stick :=
  fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp (cwStick_torsionFreeFundamentalGroup_iff.mp h)).2

end RealProjectiveThreeSpace

end TopologyByExample.SphereManifolds

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.CWWildMotion
section _Consolidated_005

/-!
# Moving the sphere between the ends of a prism

Join a reflection fixing the chosen vertex to the antipodal map by composing
two line reflections and a negation. Along the middle slice of the prism
the antipodal map acts without fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.Wild

local notation "S²" => EuclSphere 2
local notation "E" => EuclideanSpace ℝ (Fin 3)

private def reflectFun (v p : S²) : S² :=
  ⟨(Submodule.span ℝ ({v.val} : Set E)).reflection p.val, by
    rw [mem_sphere_zero_iff_norm, LinearIsometryEquiv.norm_map, norm_eq_of_mem_sphere p]⟩

private def reflect (v : S²) : S² ≃ₜ S² :=
  have hf : Continuous (reflectFun v) := by
    exact ((Submodule.span ℝ ({v.val} : Set E)).reflection.continuous.comp
      continuous_subtypeVal).subtype_mk (fun p ↦ (reflectFun v p).property)
  have hi : Function.LeftInverse (reflectFun v) (reflectFun v) := fun p ↦
    Subtype.ext (Submodule.reflection_reflection _ p.val)
  ⟨⟨reflectFun v, reflectFun v, hi, hi⟩, hf, hf⟩

private lemma reflected (v p : S²) :
    (reflect v p).val = (2 : ℕ) • inner ℝ v.val p.val • v.val - p.val := by
  change (Submodule.span ℝ ({v.val} : Set E)).reflection p.val = _
  rw [Submodule.reflection_singleton_apply, norm_eq_of_mem_sphere v,
    RCLike.ofReal_one, one_pow, div_one]

private lemma joint : Continuous (fun q : S² × S² ↦ reflect q.1 q.2) := by
  apply continuous_induced_rng.mpr
  change Continuous (fun q : S² × S² ↦ (reflect q.1 q.2).val)
  simp_rw [reflected]
  fun_prop

private lemma twice (v p : S²) : reflect v (reflect v p) = p :=
  (reflect v).left_inv p

private def anti : S² ≃ₜ S² :=
  let F : S² → S² := fun p ↦ ⟨-p.val, by simp⟩
  have hf : Continuous F := continuous_subtypeVal.neg.subtype_mk
    (fun p ↦ (F p).property)
  have hi : Function.LeftInverse F F := fun p ↦ Subtype.ext (neg_neg _)
  ⟨⟨F, F, hi, hi⟩, hf, hf⟩

private lemma reflect_symm (v : S²) : (reflect v).symm = reflect v := rfl

private lemma anti_symm : anti.symm = anti := rfl

private lemma apply_to (f g : I × S² → S²) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun z ↦ reflect (f z) (g z)) :=
  joint.comp (f := fun z : I × S² ↦ (f z, g z)) (hf.prodMk hg)

/-- The prism over the sphere with oscillating cylinders attached at both ends
has a fixed-point-free homeomorphism. -/
theorem paired_sphere {x : S²} : ¬HomeomorphismFixedPointProperty (Paired x) := by
  have : PathConnectedSpace S² := Sphere.pathConnectedSpace
  let f : S² → ℝ := fun y ↦ inner ℝ y.val x.val
  have cf : Continuous f := continuous_subtypeVal.inner continuous_const
  have hv : inner ℝ x.val x.val = 1 := by
    rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x, one_pow]
  obtain ⟨v, h⟩ := intermediate_value_univ (anti x) x cf
    (show (0 : ℝ) ∈ Icc (f (anti x)) (f x) from by
      change inner ℝ (-x.val) x.val ≤ 0 ∧ 0 ≤ inner ℝ x.val x.val
      rw [inner_neg_left, hv]; norm_num)
  obtain ⟨p⟩ := PathConnectedSpace.joined v x
  let g : I → S² ≃ₜ S² := fun t ↦ ((reflect (p t)).trans (reflect x)).trans anti
  refine paired_motion g ?_ ?_ ?_ ?_
  · simp only [g, Homeomorph.trans_apply]
    apply Continuous.comp (f := fun z : I × S² ↦ reflect x (reflect (p z.1) z.2))
      anti.continuous
    apply apply_to (fun _ ↦ x) (fun z ↦ reflect (p z.1) z.2) continuous_const
    exact apply_to (fun z ↦ p z.1) (fun z ↦ z.2) (p.continuous.comp continuous_fst) continuous_snd
  · simp only [g, Homeomorph.symm_trans_apply, reflect_symm, anti_symm]
    apply apply_to (fun z ↦ p z.1) (fun z ↦ reflect x (anti z.2))
      (p.continuous.comp continuous_fst)
    exact apply_to (fun _ ↦ x) (fun z ↦ anti z.2) continuous_const
      (anti.continuous.comp continuous_snd)
  · simp only [g, Homeomorph.trans_apply, p.source]
    apply Subtype.ext
    change -(reflect x (reflect v x)).val = x.val
    change inner ℝ v.val x.val = 0 at h
    rw [reflected, reflected, h, zero_smul, smul_zero, zero_sub, inner_neg_right, hv]
    simp only [Nat.reduceAdd, neg_smul, one_smul, smul_neg, sub_neg_eq_add, neg_add_rev, neg_neg]
    abel
  · intro z hz
    simp only [g, Homeomorph.trans_apply, p.target, twice] at hz
    have hneg : -z.val = z.val := congrArg Subtype.val hz
    have hz1 : inner ℝ z.val z.val = 1 := by
      rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere z, one_pow]
    have h0 := congrArg (fun u : E ↦ inner ℝ u z.val) hneg
    change inner ℝ (-z.val) z.val = inner ℝ z.val z.val at h0
    rw [inner_neg_left, hz1] at h0
    norm_num at h0

end TopologyByExample.Wild

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.CWWildPaired
section _Consolidated_006

/-!
# Prisms with paired oscillating cylinders

Two copies attached at opposite ends are exchanged by a homeomorphism
acting freely on the middle slice. Each copy contributes infinitely many
orbits, and the union retracts by deformation to the original base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open CWComplexes CWManifolds GraphStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_cwComplexSpace sphere_cwComplexSpace circle_cwComplexSpace
  threeSphere_cwComplexSpace threeSphere_pathConnectedSpace threeSphere_homogeneous
  threeSphere_nontrivial realProjectiveThreeSpace_cwComplexSpace
  realProjectiveThreeSpace_pathConnectedSpace realProjectiveThreeSpace_homogeneous
  realProjectiveThreeSpace_nontrivial Circle.nontrivial ThetaGraph.cwComplexSpace
  sphere_simplyConnected threeSphere_simplyConnected
  ThetaGraph.preconnectedSpace TailedFigureEight.cwComplexSpace
  TailedFigureEight.preconnectedSpace unitInterval_cwComplexSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected
local instance : Nontrivial (EuclSphere 2) := Sphere.nontrivial
local instance : PathConnectedSpace (EuclSphere 2) := Sphere.pathConnectedSpace
local instance : HomogeneousSpace (EuclSphere 2) := PolishSpaces.sphere_homogeneous
local instance : PathConnectedSpace Circle := cw_connected_nonempty_pathConnected
local instance : HomogeneousSpace Circle := topologicalGroup_homogeneous Circle
local instance : PathConnectedSpace ThetaGraph := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace TailedFigureEight := cw_connected_nonempty_pathConnected
local instance : PathConnectedSpace I := cw_connected_nonempty_pathConnected
local instance : Nontrivial ThetaGraph := ⟨.vtx false, .vtx true, by simp⟩
local instance : Nontrivial TailedFigureEight := ⟨.vtx false, .vtx true, by simp⟩

section
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

local instance [CWComplexSpace X] [CompactSpace X] [T2Space X] [CWComplexSpace Y] :
    CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left

local instance [HomogeneousSpace X] [HomogeneousSpace Y] :
    HomogeneousSpace (X × Y) := PolishSpaces.prod_homogeneous

private theorem circle_hSpace : AdmitsHSpaceStructure Circle := by
  have := topologicalGroup_admitsTopologicalGroupStructure Circle
  exact admitsTopologicalGroupStructure_admitsHSpaceStructure


private theorem finite_iff (e : ContinuousMap.HomotopyEquiv X Y) :
    FiniteFundamentalGroupSpace X ↔ FiniteFundamentalGroupSpace Y := by
  constructor
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out (e.symm z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv e.symm z).injective⟩
  · exact fun h ↦ ⟨fun z ↦ by
      have := h.out (e z)
      exact Finite.of_injective _
        (homotopyEquivFundamentalGroupMulEquiv e z).injective⟩

/-- Paired cylinders over the sphere. -/
abbrev PSphere := Paired (point (EuclSphere 2))

namespace PSphere

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PSphere :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PSphere :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PSphere :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PSphere :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PSphere :=
  paired_sphere

/-- Collapse the attached cylinders. -/
theorem simply : SimplyConnectedSpace PSphere := by
  rw [(pairedEquiv _).simplyConnectedSpace_iff]
  exact sphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PSphere := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact sphere_torsionFreeHomology

/-- The rational homology is unchanged. -/
theorem rat : ¬RationallyAcyclicSpace PSphere := by
  rw [(rationallyAcyclicSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact sphere_not_rationallyAcyclic

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace PSphere := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact sphere_not_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure PSphere :=
  paired_noHSpace sphere_not_hSpace

end PSphere

/-- Paired cylinders over the three-sphere. -/
abbrev PThree := Paired (point (ThreeSphere))

namespace PThree

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PThree :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PThree :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PThree :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PThree :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PThree :=
  paired_group

/-- Collapse the attached cylinders. -/
theorem simply : SimplyConnectedSpace PThree := by
  rw [(pairedEquiv _).simplyConnectedSpace_iff]
  exact threeSphere_simplyConnected

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PThree := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact threeSphere_torsionFreeHomology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PThree := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact threeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PThree :=
  paired_hSpace threeSphere_admitsHSpaceStructure

end PThree

/-- Paired cylinders over the real projective three-space. -/
abbrev PRP3 := Paired (point (RealProjectiveThreeSpace))

namespace PRP3

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PRP3 :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PRP3 :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PRP3 :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PRP3 :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PRP3 :=
  paired_group

/-- Collapse the attached cylinders. -/
theorem simply : ¬SimplyConnectedSpace PRP3 := by
  rw [(pairedEquiv _).simplyConnectedSpace_iff]
  exact realProjectiveThreeSpace_not_simplyConnected

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace PRP3 := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact realProjectiveThreeSpace_abelianFundamentalGroup

/-- The fundamental group is unchanged. -/
theorem finite : FiniteFundamentalGroupSpace PRP3 := by
  rw [finite_iff (pairedEquiv _)]
  exact realProjectiveThreeSpace_finiteFundamentalGroup

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PRP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact realProjectiveThreeSpace_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PRP3 :=
  paired_hSpace realProjectiveThreeSpace_admitsHSpaceStructure

end PRP3

/-- Paired cylinders over the torus. -/
abbrev PTorus := Paired (point (Circle × Circle))

namespace PTorus

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTorus :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTorus :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTorus :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTorus :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTorus :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTorus := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTorus := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact torus_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PTorus :=
  paired_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, circle_hSpace⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace PTorus := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_aspherical_iff.mpr ⟨circle_aspherical, circle_aspherical⟩

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTorus := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact torus_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTorus := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, circle_torsionFreeFundamentalGroup⟩

end PTorus

/-- Paired cylinders over the product of the circle and the sphere. -/
abbrev PTube := Paired (point (Circle × EuclSphere 2))

namespace PTube

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTube :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTube :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTube :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTube :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTube :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTube := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure PTube :=
  paired_noHSpace (fun h ↦ sphere_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTube := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact CircleSphereStick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTube := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ sphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTube := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact CircleSphereStick.torsionFreeProduct

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTube := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace PTube := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, simplyConnected_abelianFundamentalGroup⟩

end PTube

/-- Paired cylinders over the product of the circle and the real projective plane. -/
abbrev PTubeP := Paired (point (Circle × RealProjectivePlane))

namespace PTubeP

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTubeP :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTubeP :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTubeP :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTubeP :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTubeP :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTubeP := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- Use the pointed deformation retraction. -/
theorem hspace : ¬AdmitsHSpaceStructure PTubeP :=
  paired_noHSpace (fun h ↦ realProjectivePlane_not_hSpace
    (prod_admitsHSpaceStructure_iff.mp h).2)

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTubeP := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact CircleRP2Stick.eulerProduct

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTubeP := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectivePlane_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PTubeP := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectivePlane_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem abelian : AbelianFundamentalGroupSpace PTubeP := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_abelianFundamentalGroup_iff.mpr
    ⟨circle_abelianFundamentalGroup, realProjectivePlane_abelianFundamentalGroup⟩

end PTubeP

/-- Paired cylinders over the product of the circle and the three-sphere. -/
abbrev PTube3 := Paired (point (Circle × ThreeSphere))

namespace PTube3

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTube3 :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTube3 :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTube3 :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTube3 :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTube3 :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTube3 := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTube3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact circleCrossThreeSphere_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PTube3 :=
  paired_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, threeSphere_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTube3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ threeSphere_not_aspherical (prod_aspherical_iff.mp h).2

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTube3 := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact circleCrossThreeSphere_torsionFreeHomology

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTube3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact prod_torsionFreeFundamentalGroup_iff.mpr
    ⟨circle_torsionFreeFundamentalGroup, simplyConnected_torsionFreeFundamentalGroup⟩

end PTube3

/-- Paired cylinders over the product of the circle and real projective three-space. -/
abbrev PTubeP3 := Paired (point (Circle × RealProjectiveThreeSpace))

namespace PTubeP3

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTubeP3 :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTubeP3 :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTubeP3 :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTubeP3 :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTubeP3 :=
  paired_group_prod

/-- The fundamental group is unchanged. -/
theorem finite : ¬FiniteFundamentalGroupSpace PTubeP3 := by
  rw [finite_iff (pairedEquiv _)]
  exact fun h ↦ circle_not_finiteFundamentalGroup (prod_finiteFundamentalGroup_iff.mp h).1

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PTubeP3 := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact circleCrossRP3_eulerCharacteristicZero

/-- Use the pointed deformation retraction. -/
theorem hspace : AdmitsHSpaceStructure PTubeP3 :=
  paired_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨circle_hSpace, realProjectiveThreeSpace_admitsHSpaceStructure⟩)

/-- The higher homotopy groups are unchanged. -/
theorem asph : ¬AsphericalSpace PTubeP3 := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_aspherical (prod_aspherical_iff.mp h).2

/-- The fundamental group is unchanged. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace PTubeP3 := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
    (prod_torsionFreeFundamentalGroup_iff.mp h).2

end PTubeP3

/-- Paired oscillating cylinders on opposite vertices of the prism over the theta graph. -/
abbrev PTheta := Twins ((.vtx false : ThetaGraph), (0 : I)) ((.vtx true : ThetaGraph), (1 : I))

private def equivTheta : ContinuousMap.HomotopyEquiv PTheta (ThetaGraph × I) := by
  have : T2Space (Attach ((.vtx false : ThetaGraph), (0 : I))) :=
    (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  exact (attachEquiv _).trans (attachEquiv _)

namespace PTheta

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PTheta := by
  obtain ⟨a,h⟩ := theta.markedVertices
  obtain ⟨u,hu⟩ := h false
  obtain ⟨v,hv⟩ := h true
  obtain ⟨b,i,j,hi,hj⟩ := Prism.markedPair a u v
  have hc := twins_cw b i j
  rw [hi,hj,hu,hv] at hc
  exact hc

/-- All three pieces are compact. -/
theorem compact : CompactSpace PTheta := by
  have : CompactSpace (Attach ((.vtx false : ThetaGraph), (0 : I))) := attach_compact
  exact attach_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PTheta := by
  have : PreconnectedSpace (Attach ((.vtx false : ThetaGraph), (0 : I))) := attach_connected
  exact attach_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PTheta := by
  exact twins_infinite (fun p ↦ prod_compl_singleton_isPreconnected p.1 p.2)

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PTheta := by
  obtain ⟨e, h₀, h₁, hf⟩ := ThetaGraph.exists_swapping
  refine twins_noHfpp (e.prodCongr unitInterval.symmHomeomorph)
    (Prod.ext h₀ unitInterval.symm_zero) (Prod.ext h₁ unitInterval.symm_one) ?_
  exact fun z hz ↦ hf z.1 (congrArg Prod.fst hz)

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace PTheta := by
  rw [(asphericalSpace_iff_of_homotopyEquiv equivTheta)]
  exact cwStick_aspherical_iff.mp GraphStick.Cylinder.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace PTheta := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv equivTheta)]
  exact fun h ↦ GraphStick.Cylinder.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PTheta := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equivTheta)]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Cylinder.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace PTheta := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv equivTheta)]
  exact fun h ↦ GraphStick.Cylinder.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PTheta := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv equivTheta)]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Cylinder.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : ¬EulerCharacteristicZeroSpace PTheta := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv equivTheta)]
  exact fun h ↦ GraphStick.Cylinder.euler (cwStick_eulerCharacteristicZero_iff.mpr h)

end PTheta

/-- Paired cylinders over the product of the circle and the tailed figure-eight. -/
abbrev PLoops := Paired (point (Circle × TailedFigureEight))

namespace PLoops

/-- The attachments identify vertices. -/
theorem cw : CWComplexSpace PLoops :=
  paired_cw

/-- All three pieces are compact. -/
theorem compact : CompactSpace PLoops :=
  paired_compact

/-- The cylinders meet the connected prism. -/
theorem connected : PreconnectedSpace PLoops :=
  paired_connected

/-- An oscillating cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PLoops :=
  paired_infinite

/-- A free homeomorphism exchanges the two cylinders. -/
theorem hfpp : ¬HomeomorphismFixedPointProperty PLoops :=
  paired_group_prod

/-- The higher homotopy groups are unchanged. -/
theorem asph : AsphericalSpace PLoops := by
  rw [(asphericalSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_aspherical_iff.mp GraphStick.Loops.aspherical

/-- The fundamental group is unchanged. -/
theorem abelian : ¬AbelianFundamentalGroupSpace PLoops := by
  rw [(abelianFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ GraphStick.Loops.nonabelian (cwStick_abelianFundamentalGroup_iff.mpr h)

/-- The fundamental group is unchanged. -/
theorem torsion : TorsionFreeFundamentalGroupSpace PLoops := by
  rw [(torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_torsionFreeFundamentalGroup_iff.mp GraphStick.Loops.torsionFree

/-- The first homology group is unchanged. -/
theorem first : ¬TrivialFirstHomologySpace PLoops := by
  rw [(trivialFirstHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact fun h ↦ GraphStick.Loops.first (cwStick_trivialFirstHomology_iff.mpr h)

/-- The integral homology is unchanged. -/
theorem hom : TorsionFreeHomologySpace PLoops := by
  rw [(torsionFreeHomologySpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_torsionFreeHomology_iff.mp GraphStick.Loops.homology

/-- The Euler characteristic is unchanged. -/
theorem euler : EulerCharacteristicZeroSpace PLoops := by
  rw [(eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (pairedEquiv _))]
  exact cwStick_eulerCharacteristicZero_iff.mp GraphStick.Loops.euler

end PLoops

end

end TopologyByExample.Wild

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.InfiniteRealProjectiveSpace
section _Consolidated_007

/-!
# Infinite real projective space `ℝP^∞`

We construct the infinite sphere `S^∞` as the unit sphere in the finitely supported sequences
`ℕ →₀ ℝ` equipped with the weak (inductive limit) topology from the finite-dimensional unit spheres
`S^n`, and define `InfiniteRealProjectiveSpace` (`ℝP^∞`) as its quotient by the antipodal action of
`Multiplicative (ZMod 2)`.

## Main results

* `TopologyByExample.InfiniteRealProjectiveSpace.nonempty`
* `TopologyByExample.InfiniteRealProjectiveSpace.asphericalSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.not_finitelyGeneratedHomologySpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.not_acyclicSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.rationallyAcyclicSpace`
* `TopologyByExample.InfiniteRealProjectiveSpace.cardinalityContinuum`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function
open Convexity
open scoped unitInterval Cardinal

namespace TopologyByExample

private lemma zmod2_eq_zero_or_one (x : ZMod 2) : x = 0 ∨ x = 1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

/-! ### The infinite sphere `S^∞` with the weak topology -/

/-- Sum of squares of a finitely supported real sequence. -/
def infSphereNormSq (x : ℕ →₀ ℝ) : ℝ :=
  x.sum (fun _ r ↦ r ^ 2)

/-- The infinite sphere `S^∞`: finitely supported real sequences of Euclidean norm `1`, equipped
with the weak (colimit) topology induced by the finite-dimensional unit spheres `S^n`. -/
def InfiniteSphere : Type :=
  {x : ℕ →₀ ℝ // infSphereNormSq x = 1}

namespace InfiniteSphere

lemma normSq_nonneg (x : ℕ →₀ ℝ) : 0 ≤ infSphereNormSq x :=
  Finsupp.sum_nonneg fun _ _ ↦ sq_nonneg _

lemma normSq_eq_zero_iff (x : ℕ →₀ ℝ) : infSphereNormSq x = 0 ↔ x = 0 := by
  constructor
  · intro h
    ext n
    have h0 : ∀ i ∈ x.support, (x i) ^ 2 = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg fun i _ ↦ sq_nonneg (x i)).mp h
    by_cases hn : n ∈ x.support
    · exact sq_eq_zero_iff.mp (h0 n hn)
    · exact Finsupp.notMem_support_iff.mp hn
  · rintro rfl
    simp only [infSphereNormSq, Finsupp.sum_zero_index]

lemma normSq_pos_of_ne_zero {x : ℕ →₀ ℝ} (hx : x ≠ 0) : 0 < infSphereNormSq x :=
  lt_of_le_of_ne (normSq_nonneg x) (Ne.symm (mt (normSq_eq_zero_iff x).mp hx))

lemma normSq_smul (c : ℝ) (x : ℕ →₀ ℝ) : infSphereNormSq (c • x) = c ^ 2 * infSphereNormSq x := by
  rw [infSphereNormSq, infSphereNormSq,
    Finsupp.sum_of_support_subset (c • x) Finsupp.support_smul _ (by simp),
    Finsupp.sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, mul_pow]

lemma normSq_neg (x : ℕ →₀ ℝ) : infSphereNormSq (-x) = infSphereNormSq x := by
  have := normSq_smul (-1) x
  simpa only [neg_smul, one_smul, even_two, Even.neg_pow, one_pow, one_mul] using this

/-- Normalize a nonzero finitely supported sequence to lie on `S^∞`. -/
def normalize (x : ℕ →₀ ℝ) (hx : x ≠ 0) : InfiniteSphere :=
  ⟨(Real.sqrt (infSphereNormSq x))⁻¹ • x, by
    rw [normSq_smul, inv_pow, Real.sq_sqrt (normSq_nonneg x)]
    exact inv_mul_cancel₀ (ne_of_gt (normSq_pos_of_ne_zero hx))⟩

/-- Inclusion of `ℝ^{n+1}` into `ℕ →₀ ℝ` on the first `n + 1` coordinates. -/
def embVec (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) : ℕ →₀ ℝ :=
  Finsupp.equivFunOnFinite.symm v |>.mapDomain Fin.val

@[simp] lemma embVec_apply (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) (k : ℕ) :
    embVec n v k = if h : k < n + 1 then v ⟨k, h⟩ else 0 := by
  unfold embVec
  by_cases h : k < n + 1
  · simp only [h, ↓reduceDIte]
    rw [Finsupp.mapDomain_apply, Finsupp.sum_fintype _ _ (by simp)]
    simp only [Finsupp.single_apply]
    rw [Finset.sum_eq_single (⟨k, h⟩ : Fin (n + 1))]
    · simp only [↓reduceIte, Finsupp.equivFunOnFinite_symm_apply_apply]
    · intro b _ hb
      have hne : b.val ≠ k := fun heq ↦ hb (Fin.ext heq)
      simp only [hne, ↓reduceIte]
    · simp only [Finset.mem_univ, not_true_eq_false, ↓reduceIte,
        Finsupp.equivFunOnFinite_symm_apply_apply, IsEmpty.forall_iff]
  · simp only [h, ↓reduceDIte]
    refine Finsupp.mapDomain_of_notMem_range _ _ ?_
    rintro ⟨i, rfl⟩
    exact h i.isLt

lemma normSq_embVec (n : ℕ) (v : EuclideanSpace ℝ (Fin (n + 1))) :
    infSphereNormSq (embVec n v) = ‖v‖ ^ 2 := by
  rw [EuclideanSpace.norm_sq_eq, infSphereNormSq]
  rw [Finsupp.sum_of_support_subset (embVec n v) (s := Finset.range (n + 1)) ?_ _ (by simp)]
  · rw [Finset.sum_range]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [embVec_apply, i.isLt, ↓reduceDIte, Fin.eta, Real.norm_eq_abs, sq_abs]
  · intro k hk
    rw [Finsupp.mem_support_iff, embVec_apply] at hk
    by_contra h
    rw [Finset.mem_range] at h
    simp only [h, ↓reduceDIte, ne_eq, not_true_eq_false] at hk

/-- Inclusion of the `n`-sphere `EuclSphere n` into `InfiniteSphere`. -/
def incl (n : ℕ) (v : EuclSphere n) : InfiniteSphere :=
  ⟨embVec n v.val, by
    rw [normSq_embVec, mem_sphere_zero_iff_norm.mp v.property, one_pow]⟩

/-- The weak (inductive limit) topology on `InfiniteSphere`. -/
instance instTopologicalSpace : TopologicalSpace InfiniteSphere :=
  ⨆ n : ℕ, TopologicalSpace.coinduced (incl n) inferInstance

lemma isOpen_iff {U : Set InfiniteSphere} :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (incl n ⁻¹' U) := by
  rw [show IsOpen U ↔ @IsOpen _ (⨆ n : ℕ, TopologicalSpace.coinduced (incl n) inferInstance) U
    from Iff.rfl, isOpen_iSup_iff]
  simp only [isOpen_coinduced]

lemma continuous_incl (n : ℕ) : Continuous (incl n) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff.mp hU) n

lemma continuous_iff {Y : Type*} [TopologicalSpace Y] {f : InfiniteSphere → Y} :
    Continuous f ↔ ∀ n : ℕ, Continuous (f ∘ incl n) := by
  simp only [continuous_def, isOpen_iff, preimage_comp]
  exact ⟨fun h n U hU ↦ h U hU n, fun h U hU n ↦ h n U hU⟩

/-- Continuity of a homotopy `I × InfiniteSphere → Y` checked on each finite sphere `S^n`. -/
lemma continuous_prod_of_incl {Y : Type*} [TopologicalSpace Y] (f : I × InfiniteSphere → Y)
    (hf : ∀ n : ℕ, Continuous (fun p : I × EuclSphere n ↦ f (p.1, incl n p.2))) :
    Continuous f := by
  have hcurry : ∀ x : InfiniteSphere, Continuous (fun t : I ↦ f (t, x)) := by
    intro x
    obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ k ∈ x.val.support, k < N + 1 := by
      refine ⟨x.val.support.sup id, fun k hk ↦ ?_⟩
      exact Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
    let v : EuclideanSpace ℝ (Fin (N + 1)) := WithLp.toLp 2 (fun i : Fin (N + 1) ↦ x.val i.val)
    have hv_emb : embVec N v = x.val := by
      ext k
      rw [embVec_apply]
      by_cases hk : k < N + 1
      · simp only [hk, ↓reduceDIte, v]
      · simp only [hk, ↓reduceDIte]
        by_contra hne
        exact hk (hN k (Finsupp.mem_support_iff.mpr (Ne.symm hne)))
    have hv_mem : v ∈ sphere (0 : EuclideanSpace ℝ (Fin (N + 1))) 1 := by
      rw [mem_sphere_zero_iff_norm]
      have hsq : ‖v‖ ^ 2 = 1 := by rw [← normSq_embVec, hv_emb, x.property]
      nlinarith [norm_nonneg v]
    have hxeq : incl N ⟨v, hv_mem⟩ = x := Subtype.ext hv_emb
    rw [← hxeq]
    exact (hf N).comp (continuous_id.prodMk continuous_const)
  let g : InfiniteSphere → C(I, Y) := fun x ↦ ⟨fun t ↦ f (t, x), hcurry x⟩
  have hg : Continuous g := by
    rw [continuous_iff]
    intro n
    refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact (hf n).comp continuous_swap
  have hunc : Continuous (fun p : InfiniteSphere × I ↦ g p.1 p.2) :=
    ContinuousMap.continuous_uncurry_of_continuous (ContinuousMap.mk g hg)
  exact hunc.comp continuous_swap

/-- Coordinate projection on `InfiniteSphere` is continuous. -/
lemma continuous_coord (k : ℕ) : Continuous (fun x : InfiniteSphere ↦ x.val k) := by
  rw [continuous_iff]
  intro n
  change Continuous (fun v : EuclSphere n ↦ embVec n v.val k)
  by_cases h : k < n + 1
  · have hfun : (fun v : EuclSphere n ↦ embVec n v.val k) = fun v ↦ v.val ⟨k, h⟩ := by
      funext v; simp only [embVec_apply, h, ↓reduceDIte]
    rw [hfun]
    exact (EuclideanSpace.proj (⟨k, h⟩ : Fin (n + 1))).continuous.comp continuous_subtypeVal
  · have hfun : (fun v : EuclSphere n ↦ embVec n v.val k) = fun _ ↦ 0 := by
      funext v; simp only [embVec_apply, h, ↓reduceDIte]
    rw [hfun]
    exact continuous_const

/-- The basepoint `e₀ ∈ S^∞`. -/
def basepoint : InfiniteSphere :=
  ⟨Finsupp.single 0 1, by simp [infSphereNormSq]⟩

instance : Nonempty InfiniteSphere := ⟨basepoint⟩

/-- Right shift on `ℕ →₀ ℝ`: `(shift x) 0 = 0`, `(shift x) (n + 1) = x n`. -/
def shiftVec (x : ℕ →₀ ℝ) : ℕ →₀ ℝ :=
  x.mapDomain Nat.succ

@[simp] lemma shiftVec_zero (x : ℕ →₀ ℝ) : shiftVec x 0 = 0 :=
  Finsupp.mapDomain_of_notMem_range _ _ (by simp)

@[simp] lemma shiftVec_succ (x : ℕ →₀ ℝ) (n : ℕ) : shiftVec x (n + 1) = x n := by
  rw [shiftVec, Finsupp.mapDomain_apply, Finsupp.sum]
  by_cases hn : n ∈ x.support
  · rw [Finset.sum_eq_single n]
    · simp only [Nat.succ_eq_add_one, Finsupp.single_eq_same]
    · intro b _ hb
      exact Finsupp.single_eq_of_ne (by omega)
    · intro hnot; exact absurd hn hnot
  · rw [Finsupp.notMem_support_iff.mp hn]
    refine Finset.sum_eq_zero fun b hb ↦ ?_
    have hne : b ≠ n := fun heq ↦ hn (heq ▸ hb)
    exact Finsupp.single_eq_of_ne (by omega)

lemma normSq_shiftVec (x : ℕ →₀ ℝ) : infSphereNormSq (shiftVec x) = infSphereNormSq x := by
  simp only [infSphereNormSq, shiftVec, Nat.succ_eq_add_one,
      Finsupp.sum_mapDomain_index_inj Nat.succ_injective]

/-- Convex combination of `x` and `shiftVec x` is never zero for `x ≠ 0`. -/
lemma shift_comb_ne_zero (t : I) (x : InfiniteSphere) :
    (1 - (t : ℝ)) • x.val + (t : ℝ) • shiftVec x.val ≠ 0 := by
  have hx0 : x.val ≠ 0 := by
    intro h
    have := x.property
    simp only [infSphereNormSq, h, Finsupp.sum_zero_index, zero_ne_one] at this
  by_cases ht0 : (t : ℝ) = 0
  · simpa only [ht0, sub_zero, one_smul, zero_smul, add_zero, ne_eq] using hx0
  by_cases ht1 : (t : ℝ) = 1
  · intro h
    simp only [ht1, sub_self, zero_smul, zero_add, one_smul] at h
    have := normSq_shiftVec x.val
    rw [h, x.property] at this
    simp only [infSphereNormSq, Finsupp.sum_zero_index, zero_ne_one] at this
  have h1t : (1 - (t : ℝ)) ≠ 0 := sub_ne_zero.mpr (Ne.symm ht1)
  have hsupp : x.val.support.Nonempty := Finsupp.support_nonempty_iff.mpr hx0
  let k := x.val.support.min' hsupp
  have hk_mem : k ∈ x.val.support := Finset.min'_mem _ hsupp
  have hk_ne : x.val k ≠ 0 := Finsupp.mem_support_iff.mp hk_mem
  have hshift_k : shiftVec x.val k = 0 := by
    rcases hk_eq : k with _ | m
    · exact shiftVec_zero x.val
    · rw [shiftVec_succ]
      by_contra hm
      have hm_mem : m ∈ x.val.support := Finsupp.mem_support_iff.mpr hm
      have hle : k ≤ m := Finset.min'_le _ m hm_mem
      omega
  intro hzero
  have hval := DFunLike.congr_fun hzero k
  simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    hshift_k, mul_zero, add_zero, Finsupp.coe_zero, Pi.zero_apply] at hval
  exact mul_ne_zero h1t hk_ne hval

/-- Convex combination of `shiftVec x` and `e₀` is never zero. -/
lemma push_comb_ne_zero (t : I) (x : InfiniteSphere) :
    (1 - (t : ℝ)) • shiftVec x.val + (t : ℝ) • Finsupp.single 0 (1 : ℝ) ≠ 0 := by
  intro hzero
  by_cases ht0 : t = 0
  · simp only [ht0, Set.Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero] at hzero
    have := normSq_shiftVec x.val
    rw [hzero, x.property] at this
    simp only [infSphereNormSq, Finsupp.sum_zero_index, zero_ne_one] at this
  · have hval := DFunLike.congr_fun hzero 0
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      shiftVec_zero, mul_zero, zero_add, Finsupp.single_eq_same, mul_one, Finsupp.coe_zero,
      Pi.zero_apply] at hval
    exact ht0 (Subtype.ext hval)

/-- Step 1 of the contraction: homotopy from `id` to the right shift. -/
def shiftHomotopyFun (p : I × InfiniteSphere) : InfiniteSphere :=
  normalize ((1 - (p.1 : ℝ)) • p.2.val + (p.1 : ℝ) • shiftVec p.2.val)
    (shift_comb_ne_zero p.1 p.2)

/-- Step 2 of the contraction: homotopy from the right shift to `basepoint`. -/
def pushHomotopyFun (p : I × InfiniteSphere) : InfiniteSphere :=
  normalize ((1 - (p.1 : ℝ)) • shiftVec p.2.val + (p.1 : ℝ) • Finsupp.single 0 (1 : ℝ))
    (push_comb_ne_zero p.1 p.2)

lemma continuous_shiftHomotopyFun : Continuous shiftHomotopyFun := by
  refine continuous_prod_of_incl shiftHomotopyFun fun n ↦ ?_
  let f : I × EuclSphere n → EuclideanSpace ℝ (Fin (n + 2)) := fun p ↦
    WithLp.toLp 2 fun i : Fin (n + 2) ↦
      (1 - (p.1 : ℝ)) * (if h : i.val < n + 1 then p.2.val ⟨i.val, h⟩ else 0) +
      (p.1 : ℝ) * (if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0)
  have hf_emb (p : I × EuclSphere n) :
      embVec (n + 1) (f p) = (1 - (p.1 : ℝ)) • (incl n p.2).val +
        (p.1 : ℝ) • shiftVec (incl n p.2).val := by
    ext k
    rw [embVec_apply]
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, incl]
    by_cases hk2 : k < n + 2
    · simp only [hk2, ↓reduceDIte, f]
      congr 1
      · rw [embVec_apply]
      · cases k with
        | zero => simp only [lt_self_iff_false, ↓reduceDIte, mul_zero, shiftVec_zero]
        | succ m =>
          have hm : m < n + 1 := by omega
          simp only [lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, ↓reduceDIte,
              add_tsub_cancel_right, shiftVec_succ, embVec_apply, hm]
    · simp only [hk2, ↓reduceDIte]
      have hk1 : ¬(k < n + 1) := by omega
      have hshift : shiftVec (embVec n p.2.val) k = 0 := by
        cases k with
        | zero => exact shiftVec_zero _
        | succ m =>
          have hm : ¬(m < n + 1) := by omega
          simp only [shiftVec_succ, embVec_apply, hm, ↓reduceDIte]
      simp only [embVec_apply, hk1, ↓reduceDIte, mul_zero, hshift, add_zero]
  have hf_ne (p : I × EuclSphere n) : f p ≠ 0 := by
    intro h0
    have h1 := hf_emb p
    rw [h0] at h1
    have hem0 : embVec (n + 1) 0 = 0 := by ext k; simp only [embVec_apply, Order.lt_add_one_iff,
        PiLp.zero_apply, dite_eq_ite, ite_self, Finsupp.coe_zero, Pi.zero_apply]
    rw [hem0] at h1
    exact shift_comb_ne_zero p.1 (incl n p.2) h1.symm
  have hf_cont : Continuous f := by
    refine (EuclideanSpace.equiv (Fin (n + 2)) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
    have h1 : Continuous (fun p : I × EuclSphere n ↦
        if h : i.val < n + 1 then p.2.val ⟨i.val, h⟩ else 0) := by
      by_cases h : i.val < n + 1
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val, h⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    have h2 : Continuous (fun p : I × EuclSphere n ↦
        if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) := by
      by_cases h : 0 < i.val
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val - 1, by omega⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul h1).add
      ((continuous_subtypeVal.comp continuous_fst).mul h2)
  let g : I × EuclSphere n → EuclSphere (n + 1) := fun p ↦
    ⟨‖f p‖⁻¹ • f p, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hf_ne p))]⟩
  have hg_cont : Continuous g :=
    ((hf_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hf_ne p)).smul hf_cont).subtype_mk _
  have heq : (fun p : I × EuclSphere n ↦ shiftHomotopyFun (p.1, incl n p.2)) =
      incl (n + 1) ∘ g := by
    funext p
    apply Subtype.ext
    change ((Real.sqrt (infSphereNormSq _))⁻¹ • _) = embVec (n + 1) (‖f p‖⁻¹ • f p)
    rw [← hf_emb p, normSq_embVec, Real.sqrt_sq (norm_nonneg (f p))]
    ext k
    simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, embVec_apply]
    by_cases hk : k < n + 2 <;> simp [hk]
  rw [heq]
  exact (continuous_incl (n + 1)).comp hg_cont

lemma continuous_pushHomotopyFun : Continuous pushHomotopyFun := by
  refine continuous_prod_of_incl pushHomotopyFun fun n ↦ ?_
  let f : I × EuclSphere n → EuclideanSpace ℝ (Fin (n + 2)) := fun p ↦
    WithLp.toLp 2 fun i : Fin (n + 2) ↦
      (1 - (p.1 : ℝ)) * (if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) +
      (p.1 : ℝ) * (if i.val = 0 then 1 else 0)
  have hf_emb (p : I × EuclSphere n) :
      embVec (n + 1) (f p) = (1 - (p.1 : ℝ)) • shiftVec (incl n p.2).val +
        (p.1 : ℝ) • Finsupp.single 0 (1 : ℝ) := by
    ext k
    rw [embVec_apply]
    simp only [Finsupp.coe_add, Finsupp.coe_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul, incl]
    by_cases hk2 : k < n + 2
    · simp only [hk2, ↓reduceDIte, f]
      cases k with
      | zero => simp only [lt_self_iff_false, ↓reduceDIte, mul_zero, ↓reduceIte, mul_one, zero_add,
          shiftVec_zero, Finsupp.single_eq_same]
      | succ m =>
        have hm : m < n + 1 := by omega
        simp only [lt_add_iff_pos_left, Order.lt_add_one_iff, zero_le, ↓reduceDIte,
            add_tsub_cancel_right, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte,
            mul_zero, add_zero, shiftVec_succ, embVec_apply, hm, ne_eq, not_false_eq_true,
            Finsupp.single_eq_of_ne]
    · simp only [hk2, ↓reduceDIte]
      cases k with
      | zero => omega
      | succ m =>
        have hm : ¬(m < n + 1) := by omega
        simp only [shiftVec_succ, embVec_apply, hm, ↓reduceDIte, mul_zero, ne_eq,
            Nat.add_eq_zero_iff, one_ne_zero, and_false, not_false_eq_true,
            Finsupp.single_eq_of_ne, add_zero]
  have hf_ne (p : I × EuclSphere n) : f p ≠ 0 := by
    intro h0
    have h1 := hf_emb p
    rw [h0] at h1
    have hem0 : embVec (n + 1) 0 = 0 := by ext k; simp only [embVec_apply, Order.lt_add_one_iff,
        PiLp.zero_apply, dite_eq_ite, ite_self, Finsupp.coe_zero, Pi.zero_apply]
    rw [hem0] at h1
    exact push_comb_ne_zero p.1 (incl n p.2) h1.symm
  have hf_cont : Continuous f := by
    refine (EuclideanSpace.equiv (Fin (n + 2)) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
    have h1 : Continuous (fun p : I × EuclSphere n ↦
        if h : 0 < i.val then p.2.val ⟨i.val - 1, by omega⟩ else 0) := by
      by_cases h : 0 < i.val
      · simp only [h, ↓reduceDIte]
        exact (EuclideanSpace.proj (⟨i.val - 1, by omega⟩ : Fin (n + 1))).continuous.comp
          (continuous_subtypeVal.comp continuous_snd)
      · simp only [h, ↓reduceDIte]
        exact continuous_const
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul h1).add
      ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
  let g : I × EuclSphere n → EuclSphere (n + 1) := fun p ↦
    ⟨‖f p‖⁻¹ • f p, by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hf_ne p))]⟩
  have hg_cont : Continuous g :=
    ((hf_cont.norm.inv₀ fun p ↦ norm_ne_zero_iff.mpr (hf_ne p)).smul hf_cont).subtype_mk _
  have heq : (fun p : I × EuclSphere n ↦ pushHomotopyFun (p.1, incl n p.2)) =
      incl (n + 1) ∘ g := by
    funext p
    apply Subtype.ext
    change ((Real.sqrt (infSphereNormSq _))⁻¹ • _) = embVec (n + 1) (‖f p‖⁻¹ • f p)
    rw [← hf_emb p, normSq_embVec, Real.sqrt_sq (norm_nonneg (f p))]
    ext k
    simp only [Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, embVec_apply]
    by_cases hk : k < n + 2 <;> simp [hk]
  rw [heq]
  exact (continuous_incl (n + 1)).comp hg_cont

/-- The right-shift self-map on `S^∞`. -/
def shiftMap : C(InfiniteSphere, InfiniteSphere) where
  toFun x := ⟨shiftVec x.val, (normSq_shiftVec x.val).trans x.property⟩
  continuous_toFun := by
    have heq : (fun x : InfiniteSphere ↦
        (⟨shiftVec x.val, (normSq_shiftVec x.val).trans x.property⟩ : InfiniteSphere)) =
        fun x ↦ shiftHomotopyFun (1, x) := by
      funext x
      apply Subtype.ext
      simp only [shiftHomotopyFun, normalize, Icc.coe_one, sub_self, zero_smul, one_smul, zero_add,
          normSq_shiftVec, x.property, Real.sqrt_one, inv_one]
    rw [heq]
    exact continuous_shiftHomotopyFun.comp (continuous_const.prodMk continuous_id)

/-- `S^∞` with the weak topology is contractible. -/
instance contractibleSpace : ContractibleSpace InfiniteSphere := by
  have h1 : (ContinuousMap.id InfiniteSphere).Homotopic shiftMap := by
    refine ⟨{
      toFun := shiftHomotopyFun
      continuous_toFun := continuous_shiftHomotopyFun
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        simp only [shiftHomotopyFun, normalize, Icc.coe_zero, sub_zero, one_smul, zero_smul,
            add_zero, x.property, Real.sqrt_one, inv_one, ContinuousMap.id_apply]
      map_one_left := fun x ↦ by
        apply Subtype.ext
        simp only [shiftHomotopyFun, normalize, Icc.coe_one, sub_self, zero_smul, one_smul,
            zero_add, normSq_shiftVec, x.property, Real.sqrt_one, inv_one]
        rfl
    }⟩
  have h2 : shiftMap.Homotopic (ContinuousMap.const InfiniteSphere basepoint) := by
    refine ⟨{
      toFun := pushHomotopyFun
      continuous_toFun := continuous_pushHomotopyFun
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        simp only [pushHomotopyFun, normalize, Icc.coe_zero, sub_zero, one_smul, zero_smul,
            add_zero, normSq_shiftVec, x.property, Real.sqrt_one, inv_one]
        rfl
      map_one_left := fun x ↦ by
        apply Subtype.ext
        simp only [infSphereNormSq, pushHomotopyFun, normalize, Icc.coe_one, sub_self, zero_smul,
            one_smul, zero_add, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
            Finsupp.sum_single_index, one_pow, Real.sqrt_one, inv_one, ContinuousMap.const_apply]
        rfl
    }⟩
  exact ⟨⟨{
    toFun := ContinuousMap.const InfiniteSphere ()
    invFun := ContinuousMap.const Unit basepoint
    left_inv := (h1.trans h2).symm
    right_inv := ContinuousMap.Homotopic.refl _
  }⟩⟩

/-! ### The antipodal action on `S^∞` -/

/-- Antipodal scalar action of `Multiplicative (ZMod 2)` on `S^∞`. -/
def antipodalSMul (g : Multiplicative (ZMod 2)) (x : InfiniteSphere) : InfiniteSphere :=
  if Multiplicative.toAdd g = 0 then x
  else ⟨-x.val, (normSq_neg x.val).trans x.property⟩

/-- The antipodal `MulAction` of `Multiplicative (ZMod 2)` on `S^∞`. -/
instance antipodalAction : MulAction (Multiplicative (ZMod 2)) InfiniteSphere where
  smul := antipodalSMul
  one_smul x := by
    change antipodalSMul 1 x = x
    simp only [antipodalSMul, toAdd_one, ↓reduceIte]
  mul_smul g₁ g₂ x := by
    change antipodalSMul (g₁ * g₂) x = antipodalSMul g₁ (antipodalSMul g₂ x)
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g₁) with h1 | h1 <;>
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g₂) with h2 | h2
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 0 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 0; rw [h1, h2]; decide
      simp only [antipodalSMul, h12, ↓reduceIte, h1, h2]
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 1 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 1; rw [h1, h2]; decide
      simp only [antipodalSMul, h12, one_ne_zero, ↓reduceIte, h1, h2]
      rfl
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 1 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 1; rw [h1, h2]; decide
      simp only [antipodalSMul, h12, one_ne_zero, ↓reduceIte, h1, h2]
      rfl
    · have h12 : Multiplicative.toAdd (g₁ * g₂) = 0 := by
        change Multiplicative.toAdd g₁ + Multiplicative.toAdd g₂ = 0; rw [h1, h2]; decide
      apply Subtype.ext
      simp only [antipodalSMul, h12, ↓reduceIte, h1, one_ne_zero, h2, neg_neg]

/-- The antipodal involution `x ↦ -x` on `S^∞`. -/
def negMap (x : InfiniteSphere) : InfiniteSphere :=
  ⟨-x.val, (normSq_neg x.val).trans x.property⟩

lemma continuous_negMap : Continuous negMap := by
  rw [continuous_iff]
  intro n
  let negSn : EuclSphere n → EuclSphere n := fun v ↦
    ⟨-v.val, by simp [mem_sphere_zero_iff_norm.mp v.property]⟩
  have hneg : Continuous negSn := (continuous_subtypeVal.neg).subtype_mk _
  have heq : negMap ∘ incl n = incl n ∘ negSn := by
    funext v
    apply Subtype.ext
    ext k
    simp only [Function.comp_apply, negMap, incl, negSn, Finsupp.coe_neg, Pi.neg_apply,
      embVec_apply]
    by_cases hk : k < n + 1 <;> simp [hk]
  rw [heq]
  exact (continuous_incl n).comp hneg

/-- Setoid of the antipodal equivalence relation on `S^∞`. -/
def antipodalSetoid : Setoid InfiniteSphere :=
  MulAction.orbitRel (Multiplicative (ZMod 2)) InfiniteSphere

end InfiniteSphere

/-! ### Infinite real projective space `ℝP^∞` -/

/-- Infinite real projective space `ℝP^∞`: the quotient of `S^∞` (with the weak topology) by the
antipodal action `x ~ -x`. -/
def InfiniteRealProjectiveSpace : Type :=
  Quotient InfiniteSphere.antipodalSetoid

namespace InfiniteRealProjectiveSpace

instance instTopologicalSpace : TopologicalSpace InfiniteRealProjectiveSpace :=
  instTopologicalSpaceQuotient

/-- The quotient projection `S^∞ → ℝP^∞`. -/
def mk : InfiniteSphere → InfiniteRealProjectiveSpace :=
  Quotient.mk InfiniteSphere.antipodalSetoid

theorem nonempty : Nonempty InfiniteRealProjectiveSpace :=
  ⟨mk InfiniteSphere.basepoint⟩

/-- The projection `S^∞ → ℝP^∞` is a 2-sheeted quotient covering map. -/
theorem isQuotientCoveringMap_mk :
    IsQuotientCoveringMap mk (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with hg | hg
    · have hfun : (fun x : InfiniteSphere ↦ g • x) = id := by
        funext x
        change InfiniteSphere.antipodalSMul g x = x
        simp only [InfiniteSphere.antipodalSMul, hg, ↓reduceIte]
      rw [hfun]; exact continuous_id
    · have hfun : (fun x : InfiniteSphere ↦ g • x) = InfiniteSphere.negMap := by
        funext x
        change InfiniteSphere.antipodalSMul g x = _
        simp only [InfiniteSphere.antipodalSMul, hg, one_ne_zero, ↓reduceIte, InfiniteSphere.negMap]
        rfl
      rw [hfun]; exact InfiniteSphere.continuous_negMap
  apply_eq_iff_mem_orbit := fun {e₁ e₂} ↦ by
    change Quotient.mk InfiniteSphere.antipodalSetoid e₁ =
      Quotient.mk InfiniteSphere.antipodalSetoid e₂ ↔ _
    rw [Quotient.eq]
    rfl
  disjoint e := by
    have he0 : e.val ≠ 0 := by
      intro h
      have := e.property
      simp only [infSphereNormSq, h, Finsupp.sum_zero_index, zero_ne_one] at this
    obtain ⟨k, hk⟩ : ∃ k : ℕ, e.val k ≠ 0 := by
      by_contra! H
      exact he0 (Finsupp.ext H)
    let U : Set InfiniteSphere := {x | 0 < e.val k * x.val k}
    have hU_open : IsOpen U :=
      isOpen_lt continuous_const (continuous_const.mul (InfiniteSphere.continuous_coord k))
    have heU : e ∈ U := mul_self_pos.mpr hk
    refine ⟨U, hU_open.mem_nhds heU, fun g ⟨y, ⟨x, hx, hgx⟩, hy⟩ ↦ ?_⟩
    rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with h0 | h1
    · exact Multiplicative.toAdd.injective h0
    · exfalso
      have hsmul : (g • x).val = -x.val := by
        change (InfiniteSphere.antipodalSMul g x).val = -x.val
        simp only [InfiniteSphere.antipodalSMul, h1, one_ne_zero, ↓reduceIte]
      have hyx : y.val k = -x.val k := by
        have := congrArg (fun z : InfiniteSphere ↦ z.val k) hgx
        rw [hsmul] at this
        simpa only [Finsupp.coe_neg, Pi.neg_apply] using this.symm
      have hx' : 0 < e.val k * x.val k := hx
      have hy' : 0 < e.val k * y.val k := hy
      rw [hyx, mul_neg] at hy'
      linarith

/-- `ℝP^∞` is aspherical, being covered by the contractible space `S^∞`. -/
theorem asphericalSpace : AsphericalSpace InfiniteRealProjectiveSpace := by
  have : AsphericalSpace InfiniteSphere := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    isQuotientCoveringMap_mk.isCoveringMap isQuotientCoveringMap_mk.surjective

/-- `ℝP^∞` does not have finitely generated total homology: its integral homology is nonzero in
arbitrarily high degrees. -/
theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace InfiniteRealProjectiveSpace := by
  intro hfg
  obtain ⟨N, hN⟩ := hfg.bounded
  obtain ⟨n, hn, hnt⟩ := CWComplexes.cyclic_quotient_unbounded isQuotientCoveringMap_mk N
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((hN n hn.le).elim a b)

/-- `ℝP^∞` is not acyclic. -/
theorem not_acyclicSpace : ¬ AcyclicSpace InfiniteRealProjectiveSpace := by
  intro h
  obtain ⟨n, hn, hnt⟩ := CWComplexes.cyclic_quotient_unbounded isQuotientCoveringMap_mk 0
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((h.vanish n hn).elim a b)

/-! ### Rational acyclicity via transfer -/

section RationalTransfer

private abbrev Simp (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private theorem liftSimplex {E B G : Type} [TopologicalSpace E] [TopologicalSpace B]
    [Group G] [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G) (n : ℕ)
    (s : Simp B n) : ∃ l : Simp E n, (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp l = s := by
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

/-- A finite-group quotient covering of a contractible space is rationally acyclic. -/
theorem rationallyAcyclic_of_finite_quotientCovering {E B G : Type} [TopologicalSpace E]
    [TopologicalSpace B] [ContractibleSpace E] [Group G] [Finite G] [MulAction G E]
    {q : E → B} (hq : IsQuotientCoveringMap q G) : RationallyAcyclicSpace B := by
  let := Fintype.ofFinite G
  have : ContinuousConstSMul G E := hq.toContinuousConstSMul
  have hpc : PathConnectedSpace B :=
    hq.surjective.pathConnectedSpace hq.isCoveringMap.continuous
  refine ⟨hpc, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.mp hn)
  suffices hsub : Subsingleton (CWComplexes.ConcreteHSucc ℚ B m) from
    (CWComplexes.singularHomologySuccEquivConcrete ℚ B m).toEquiv.subsingleton
  let qC : C(E, B) := ⟨q, hq.isCoveringMap.continuous⟩
  have liftOrbit (k : ℕ) (l₁ l₂ : Simp E k) (h : qC.comp l₁ = qC.comp l₂) :
      ∃ g : G, (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l₂ = l₁ := by
    let x₀ : StdSimplex ℝ (Fin (k + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x₀)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      ((continuous_const_smul g).comp l₂.continuous) l₁.continuous (funext fun z ↦ ?_) x₀ hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  let trSimp (k : ℕ) (l : Simp E k) : ConcreteChain ℚ E k :=
    ((Fintype.card G : ℚ)⁻¹) • ∑ g : G,
      Finsupp.single ((⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l) (1 : ℚ)
  have trSimp_eq (k : ℕ) (l₁ l₂ : Simp E k) (h : qC.comp l₁ = qC.comp l₂) :
      trSimp k l₁ = trSimp k l₂ := by
    obtain ⟨h₀, hh₀⟩ := liftOrbit k l₁ l₂ h
    simp only [trSimp]
    congr 1
    rw [← hh₀]
    refine Fintype.sum_equiv (Equiv.mulRight h₀) _ _ fun g ↦ ?_
    congr 1
    ext z
    simp only [ContinuousMap.comp_apply, ContinuousMap.coe_mk, Equiv.coe_mulRight, mul_smul]
  let transfer (k : ℕ) : ConcreteChain ℚ B k →ₗ[ℚ] ConcreteChain ℚ E k :=
    Finsupp.lsum ℚ fun s ↦ LinearMap.smulRight LinearMap.id (trSimp k (liftSimplex hq k s).choose)
  have transfer_single (k : ℕ) (l : Simp E k) :
      transfer k (Finsupp.single (qC.comp l) (1 : ℚ)) = trSimp k l := by
    simp only [transfer, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply,
      one_smul]
    exact trSimp_eq k _ l (liftSimplex hq k (qC.comp l)).choose_spec
  have hcard_ne : (Fintype.card G : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have map_transfer (k : ℕ) (c : ConcreteChain ℚ B k) :
      concreteMapChain ℚ qC k (transfer k c) = c := by
    induction c using Finsupp.induction_linear with
    | zero => simp only [map_zero]
    | add a b ha hb => rw [map_add, map_add, ha, hb]
    | single s r =>
      have hsr : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by simp only [
          Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [hsr, map_smul, map_smul]
      congr 1
      obtain ⟨l, rfl⟩ := liftSimplex hq k s
      rw [transfer_single]
      simp only [trSimp, map_smul, map_sum]
      have hterm (g : G) :
          concreteMapChain ℚ qC k
            (Finsupp.single ((⟨(g • ·), continuous_const_smul g⟩ : C(E, E)).comp l) (1 : ℚ)) =
          Finsupp.single (qC.comp l) (1 : ℚ) := by
        simp only [concreteMapChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
        congr 1
        ext z
        exact hq.map_smul g
      simp only [hterm, Finset.sum_const, Finset.card_univ]
      rw [← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hcard_ne, one_smul]
  have d_transfer (k : ℕ) (c : ConcreteChain ℚ B (k + 1)) :
      concreteBoundary ℚ E k (transfer (k + 1) c) = transfer k (concreteBoundary ℚ B k c) := by
    induction c using Finsupp.induction_linear with
    | zero => simp only [map_zero]
    | add a b ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
    | single s r =>
      have hsr : Finsupp.single s r = r • Finsupp.single s (1 : ℚ) := by simp only [
          Finsupp.smul_single, smul_eq_mul, mul_one]
      rw [hsr, map_smul, map_smul, map_smul, map_smul]
      congr 1
      obtain ⟨l, rfl⟩ := liftSimplex hq (k + 1) s
      rw [transfer_single]
      simp only [trSimp, map_smul, map_sum, concreteBoundary_single]
      rw [Finset.sum_comm, Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [← Finset.smul_sum, smul_comm ((Fintype.card G : ℚ)⁻¹) ((-1 : ℚ) ^ (i : ℕ))]
      have hface : (qC.comp l).comp (stdFaceMap i) = qC.comp (l.comp (stdFaceMap i)) := rfl
      rw [hface, transfer_single]
      simp only [trSimp]
      rfl
  refine ⟨fun x y ↦ ?_⟩
  suffices h0 : ∀ z : CWComplexes.ConcreteHSucc ℚ B m, z = 0 by
    rw [h0 x, h0 y]
  intro z
  induction z using Quotient.inductionOn with
  | h z =>
    change Submodule.Quotient.mk z = 0
    rw [Submodule.Quotient.mk_eq_zero]
    have hz_ker : concreteBoundary ℚ E m (transfer (m + 1) z.val) = 0 := by
      rw [d_transfer, LinearMap.mem_ker.mp z.property, map_zero]
    have : Subsingleton (SingularHomology ℚ E (m + 1)) :=
      contractible_singularHomology_subsingleton ℚ (Nat.succ_pos m)
    obtain ⟨b, hb⟩ := CWComplexes.concrete_boundary_exists (R := ℚ) (transfer (m + 1) z.val) hz_ker
    refine ⟨concreteMapChain ℚ qC (m + 2) b, Subtype.ext ?_⟩
    change concreteBoundary ℚ B (m + 1) (concreteMapChain ℚ qC (m + 1 + 1) b) = z.val
    have hcomp := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ qC (m + 1)) b
    simp only [LinearMap.comp_apply] at hcomp
    rw [hcomp, hb, map_transfer]

end RationalTransfer

/-- `ℝP^∞` is rationally acyclic. -/
theorem rationallyAcyclicSpace : RationallyAcyclicSpace InfiniteRealProjectiveSpace :=
  rationallyAcyclic_of_finite_quotientCovering isQuotientCoveringMap_mk

/-! ### Cardinality equal to `𝔠` -/

/-- `ℝP^∞` has cardinality equal to the continuum `𝔠`. -/
theorem cardinalityContinuum : Cardinal.mk InfiniteRealProjectiveSpace = 𝔠 := by
  apply le_antisymm
  · have hq : #InfiniteRealProjectiveSpace ≤ #InfiniteSphere :=
      Cardinal.mk_le_of_surjective Quotient.exists_rep
    have hs : #InfiniteSphere ≤ #(ℕ →₀ ℝ) :=
      Cardinal.mk_subtype_le _
    have hf : #(ℕ →₀ ℝ) ≤ 𝔠 := by
      have hle : #(ℕ →₀ ℝ) ≤ #(ℕ → ℝ) :=
        Cardinal.mk_le_of_injective DFunLike.coe_injective
      simpa [Cardinal.mk_pi, Cardinal.mk_real, Cardinal.mk_nat,
        Cardinal.power_def, Cardinal.continuum_power_aleph0] using hle
    exact hq.trans (hs.trans hf)
  · let p : Ioo (0 : ℝ) 1 → InfiniteSphere := fun t ↦
      ⟨Finsupp.single 0 (t.val) + Finsupp.single 1 (Real.sqrt (1 - t.val ^ 2)), by
        have hdisj : Disjoint (Finsupp.single 0 t.val).support
            (Finsupp.single 1 (Real.sqrt (1 - t.val ^ 2))).support := by
          refine Finset.disjoint_left.mpr fun k hk0 hk1 ↦ ?_
          have h0 : k = 0 := Finset.mem_singleton.mp (Finsupp.support_single_subset hk0)
          have h1 : k = 1 := Finset.mem_singleton.mp (Finsupp.support_single_subset hk1)
          omega
        rw [infSphereNormSq, Finsupp.sum_add_index_of_disjoint hdisj]
        simp only [Finsupp.sum_single_index, zero_pow two_ne_zero]
        have hnonneg : 0 ≤ 1 - t.val ^ 2 := by nlinarith [t.property.1, t.property.2]
        rw [Real.sq_sqrt hnonneg]
        ring⟩
    let f : Ioo (0 : ℝ) 1 → InfiniteRealProjectiveSpace := fun t ↦ mk (p t)
    have hinj : Function.Injective f := by
      intro a b hab
      obtain ⟨g, hg⟩ := isQuotientCoveringMap_mk.apply_eq_iff_mem_orbit.mp hab
      rcases zmod2_eq_zero_or_one (Multiplicative.toAdd g) with h0 | h1
      · have hsmul : (g • p b).val 0 = b.val := by
          change (InfiniteSphere.antipodalSMul g (p b)).val 0 = b.val
          simp only [InfiniteSphere.antipodalSMul, h0, ↓reduceIte, Finsupp.coe_add, Pi.add_apply,
              Finsupp.single_eq_same, Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero, p]
        have hval := congrArg (fun z : InfiniteSphere ↦ z.val 0) hg
        rw [hsmul] at hval
        simp only [p, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
          Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero] at hval
        exact Subtype.ext hval.symm
      · exfalso
        have hsmul : (g • p b).val 0 = -b.val := by
          change (InfiniteSphere.antipodalSMul g (p b)).val 0 = -b.val
          simp only [InfiniteSphere.antipodalSMul, h1, one_ne_zero, ↓reduceIte, neg_add_rev,
              Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
              Finsupp.single_eq_of_ne Nat.zero_ne_one, neg_zero, Finsupp.single_eq_same, zero_add,
              p]
        have hval := congrArg (fun z : InfiniteSphere ↦ z.val 0) hg
        rw [hsmul] at hval
        simp only [p, Finsupp.coe_add, Pi.add_apply, Finsupp.single_eq_same,
          Finsupp.single_eq_of_ne Nat.zero_ne_one, add_zero] at hval
        linarith [a.property.1, b.property.1]
    have hIoo : #(Ioo (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Ioo_real zero_lt_one
    exact hIoo ▸ Cardinal.mk_le_of_injective hinj

end InfiniteRealProjectiveSpace

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.McCordSixPointTwoSphere
section _Consolidated_008

/-!
# McCord's six-point two-sphere

McCord's six-point finite model of the two-sphere is the six-element poset
`{a₀±, a₁±, a₂±}` ordered by `aᵢ± < aⱼ±` whenever `i < j`, endowed with the Alexandroff upper-set
topology (equivalently, the iterated non-Hausdorff suspension of the two-point discrete space `S⁰`).

Covering the space by the two principal upper sets `U₀ = ↑(0, false)` and `U₁ = ↑(0, true)`
gives a contractible open cover whose intersection is the four-point finite circle `S¹`, which in
turn is covered by two contractible principal upper sets intersecting in the two-point discrete
space `S⁰`. Mayer–Vietoris yields `H₀ ≅ ℤ`, `H₁ = 0`, `H₂ ≅ ℤ`, and `Hₙ = 0` for `n ≥ 3`. The
open-cover induction on the fundamental groupoid gives simple connectedness, and together with
`H₂ ≠ 0` this shows the space is not aspherical.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.McCordSixPointTwoSphere

/-- A point of McCord's six-point model of `S²`: a level `0, 1, 2` and a side `false, true`. -/
@[ext]
structure Space where
  /-- Level in `{0, 1, 2}`. -/
  level : Fin 3
  /-- Side in `{false, true}`. -/
  side : Bool
  deriving DecidableEq

/-- Equivalence between `Space` and `Fin 3 × Bool`. -/
def equivProd : Space ≃ Fin 3 × Bool where
  toFun p := (p.level, p.side)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : Fintype Space := Fintype.ofEquiv _ equivProd.symm

instance : Nonempty Space := ⟨⟨0, false⟩⟩

instance : Nontrivial Space := ⟨⟨⟨0, false⟩, ⟨0, true⟩, by decide⟩⟩

/-- The strict-level partial order on `Space`: `x ≤ y` iff `x = y` or `x.level < y.level`. -/
instance : PartialOrder Space where
  le x y := x = y ∨ x.level < y.level
  le_refl x := Or.inl rfl
  le_trans x y z hxy hyz := by
    rcases hxy with rfl | hxy
    · exact hyz
    · rcases hyz with rfl | hyz
      · exact Or.inr hxy
      · exact Or.inr (lt_trans hxy hyz)
  le_antisymm x y hxy hyx := by
    rcases hxy with rfl | hxy
    · rfl
    · rcases hyx with rfl | hyx
      · rfl
      · exact absurd (lt_trans hxy hyx) (lt_irrefl _)

/-- The upper-set (Alexandroff) topology on `Space`. -/
instance : TopologicalSpace Space := Topology.upperSet Space

instance : Topology.IsUpperSet Space := ⟨rfl⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ IsUpperSet U :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet

/-! ### Contractibility of subspaces with a least element -/

/-- Any subspace of `Space` that has a least element is contractible. -/
theorem contractibleSpace_of_exists_bot {A : Set Space} (b : A) (hb : ∀ x : A, b.val ≤ x.val) :
    ContractibleSpace A := by
  let H : ContinuousMap.Homotopy (ContinuousMap.id A) (ContinuousMap.const A b) :=
    { toFun := fun p ↦ if p.1 = 1 then b else p.2
      continuous_toFun := by
        rw [continuous_def]
        intro V hVo
        obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
        have hWup : IsUpperSet W := isOpen_iff.mp hWo
        by_cases hbW : b.val ∈ W
        · have hpre : (fun p : I × A ↦ if p.1 = 1 then b else p.2) ⁻¹'
              (Subtype.val ⁻¹' W) = univ := by
            ext ⟨t, x⟩
            simp only [mem_preimage, mem_univ, iff_true]
            by_cases ht : t = 1
            · simp only [ht, ↓reduceIte, hbW]
            · simp only [ht, ↓reduceIte]
              exact hWup (hb x) hbW
          rw [hpre]
          exact isOpen_univ
        · have hpre : (fun p : I × A ↦ if p.1 = 1 then b else p.2) ⁻¹'
              (Subtype.val ⁻¹' W) = Iio (1 : I) ×ˢ (Subtype.val ⁻¹' W) := by
            ext ⟨t, x⟩
            simp only [mem_preimage, mem_prod, mem_Iio]
            by_cases ht : t = 1
            · simp only [ht, ↓reduceIte, hbW, lt_self_iff_false, false_and]
            · have hlt : t < 1 := lt_of_le_of_ne t.property.2 ht
              simp only [ht, ↓reduceIte, hlt, true_and]
          rw [hpre]
          exact isOpen_Iio.prod (hWo.preimage continuous_subtypeVal)
      map_zero_left := fun x ↦ by
        have : (0 : I) ≠ 1 := zero_ne_one
        simp only [this, ↓reduceIte, ContinuousMap.id_apply]
      map_one_left := fun x ↦ by simp only [↓reduceIte, ContinuousMap.const_apply] }
  exact ⟨⟨ContinuousMap.const A (), ContinuousMap.const Unit b, ⟨H.symm⟩,
    ContinuousMap.Homotopic.refl _⟩⟩

/-- A comparable pair `x ≤ y` in any subspace of `Space` is joined by a path inside that
subspace. -/
theorem joined_of_le {A : Set Space} {x y : A} (hxy : x.val ≤ y.val) : Joined x y := by
  refine ⟨{ toFun := fun t ↦ if t = 0 then x else y
            continuous_toFun := ?_
            source' := by simp only [↓reduceIte]
            target' := by
              have : (1 : I) ≠ 0 := one_ne_zero
              simp only [this, ↓reduceIte] }⟩
  rw [continuous_def]
  intro V hVo
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  have hWup : IsUpperSet W := isOpen_iff.mp hWo
  by_cases hxW : x.val ∈ W
  · have hyW : y.val ∈ W := hWup hxy hxW
    have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = univ := by
      ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
    rw [hpre]; exact isOpen_univ
  · by_cases hyW : y.val ∈ W
    · have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = Ioi (0 : I) := by
        ext t
        simp only [mem_preimage, mem_Ioi]
        by_cases ht : t = 0
        · simp only [ht, ↓reduceIte, hxW, lt_self_iff_false]
        · have hgt : 0 < t := lt_of_le_of_ne t.property.1 (Ne.symm ht)
          simp only [ht, ↓reduceIte, hyW, hgt]
      rw [hpre]; exact isOpen_Ioi
    · have hpre : (fun t : I ↦ if t = 0 then x else y) ⁻¹' (Subtype.val ⁻¹' W) = ∅ := by
        ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
      rw [hpre]; exact isOpen_empty

/-! ### Open cover of `Space` and its four-point circle equator `S1` -/

/-- The lower-left contractible cone `U₀ = ↑(0, false)`. -/
def coneFalse : Set Space := {x | (⟨0, false⟩ : Space) ≤ x}

/-- The lower-right contractible cone `U₁ = ↑(0, true)`. -/
def coneTrue : Set Space := {x | (⟨0, true⟩ : Space) ≤ x}

theorem isOpen_coneFalse : IsOpen coneFalse :=
  isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy

theorem isOpen_coneTrue : IsOpen coneTrue :=
  isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy

theorem coneFalse_union_coneTrue : coneFalse ∪ coneTrue = univ := by
  ext ⟨l, s⟩
  simp only [mem_union, coneFalse, coneTrue, mem_ofPred_eq, mem_univ, iff_true]
  fin_cases l
  · cases s
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  · exact Or.inl (Or.inr (show (0 : Fin 3) < 1 by decide))
  · exact Or.inl (Or.inr (show (0 : Fin 3) < 2 by decide))

instance : ContractibleSpace (coneFalse : Set Space) :=
  contractibleSpace_of_exists_bot ⟨⟨0, false⟩, Or.inl rfl⟩ fun x ↦ x.property

instance : ContractibleSpace (coneTrue : Set Space) :=
  contractibleSpace_of_exists_bot ⟨⟨0, true⟩, Or.inl rfl⟩ fun x ↦ x.property

/-- The equator `coneFalse ∩ coneTrue` is the four-point finite circle (levels 1 and 2). -/
abbrev Equator : Type := (coneFalse ∩ coneTrue : Set Space)

theorem mem_equator_iff (x : Space) : x ∈ coneFalse ∩ coneTrue ↔ x.level ≠ 0 := by
  rcases x with ⟨l, s⟩
  fin_cases l <;> cases s <;> simp [coneFalse, coneTrue, LE.le]

/-- The equator is path-connected. -/
instance : PathConnectedSpace Equator := by
  let p1 : Equator := ⟨⟨1, false⟩, (mem_equator_iff _).mpr (by decide)⟩
  let p2f : Equator := ⟨⟨2, false⟩, (mem_equator_iff _).mpr (by decide)⟩
  let p2t : Equator := ⟨⟨2, true⟩, (mem_equator_iff _).mpr (by decide)⟩
  have hbase (x : Equator) : Joined p2f x := by
    rcases x with ⟨⟨l, s⟩, hx⟩
    have hl : l ≠ 0 := (mem_equator_iff _).mp hx
    have h12f : Joined p1 p2f :=
      joined_of_le (A := coneFalse ∩ coneTrue) (x := p1) (y := p2f) (Or.inr (by decide))
    have h12t : Joined p1 p2t :=
      joined_of_le (A := coneFalse ∩ coneTrue) (x := p1) (y := p2t) (Or.inr (by decide))
    fin_cases l
    · exact absurd rfl hl
    · exact (joined_of_le (A := coneFalse ∩ coneTrue) (x := ⟨⟨1, s⟩, hx⟩) (y := p2f)
        (Or.inr (show (1 : Fin 3) < 2 by decide))).symm
    · cases s
      · exact Joined.refl _
      · exact h12f.symm.trans h12t
  exact ⟨⟨p2f⟩, fun x y ↦ (hbase x).symm.trans (hbase y)⟩

/-- `Space` itself is path-connected. -/
instance : PathConnectedSpace Space := by
  let p0 : Space := ⟨0, false⟩
  let p2f : Space := ⟨2, false⟩
  let p2t : Space := ⟨2, true⟩
  have hbase (x : Space) : Joined p2f x := by
    rcases x with ⟨l, s⟩
    have h02f : Joined p0 p2f :=
      (joined_of_le (A := univ) (x := ⟨p0, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (by decide))).map continuous_subtypeVal
    fin_cases l
    · exact ((joined_of_le (A := univ) (x := ⟨⟨0, s⟩, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (show (0 : Fin 3) < 2 by decide))).map continuous_subtypeVal).symm
    · exact ((joined_of_le (A := univ) (x := ⟨⟨1, s⟩, trivial⟩) (y := ⟨p2f, trivial⟩)
        (Or.inr (show (1 : Fin 3) < 2 by decide))).map continuous_subtypeVal).symm
    · cases s
      · exact Joined.refl _
      · have h02t : Joined p0 p2t :=
          (joined_of_le (A := univ) (x := ⟨p0, trivial⟩) (y := ⟨p2t, trivial⟩)
            (Or.inr (by decide))).map continuous_subtypeVal
        exact h02f.symm.trans h02t
  exact ⟨⟨p2f⟩, fun x y ↦ (hbase x).symm.trans (hbase y)⟩

/-! ### Singular homology of the equator `S¹` and `Space` -/

/-- The left contractible half of the equator: `↑(1, false)`. -/
def eqConeFalse : Set Equator := {x | (⟨1, false⟩ : Space) ≤ x.val}

/-- The right contractible half of the equator: `↑(1, true)`. -/
def eqConeTrue : Set Equator := {x | (⟨1, true⟩ : Space) ≤ x.val}

theorem isOpen_eqConeFalse : IsOpen eqConeFalse := by
  have h : IsOpen {x : Space | (⟨1, false⟩ : Space) ≤ x} :=
    isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy
  exact h.preimage continuous_subtypeVal

theorem isOpen_eqConeTrue : IsOpen eqConeTrue := by
  have h : IsOpen {x : Space | (⟨1, true⟩ : Space) ≤ x} :=
    isOpen_iff.mpr fun _ _ hxy hx ↦ le_trans hx hxy
  exact h.preimage continuous_subtypeVal

theorem eqConeFalse_union_eqConeTrue : eqConeFalse ∪ eqConeTrue = univ := by
  ext ⟨⟨l, s⟩, hx⟩
  simp only [mem_union, eqConeFalse, eqConeTrue, mem_ofPred_eq, mem_univ, iff_true]
  have hl : l ≠ 0 := (mem_equator_iff _).mp hx
  fin_cases l
  · exact absurd rfl hl
  · cases s
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
  · exact Or.inl (Or.inr (show (1 : Fin 3) < 2 by decide))

/-- Homeomorphism between `eqConeFalse` and `{x : Space | (1, false) ≤ x}`. -/
def eqConeFalseHomeomorph :
    (eqConeFalse : Set Equator) ≃ₜ {x : Space | (⟨1, false⟩ : Space) ≤ x} where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, (mem_equator_iff x.val).mpr (by
    rcases x with ⟨⟨l, s⟩, hx⟩
    fin_cases l
    · rcases hx with h | h <;> cases h
    · exact show (1 : Fin 3) ≠ 0 by decide
    · exact show (2 : Fin 3) ≠ 0 by decide)⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- Homeomorphism between `eqConeTrue` and the subspace `{x : Space | (1, true) ≤ x}`. -/
def eqConeTrueHomeomorph : (eqConeTrue : Set Equator) ≃ₜ {x : Space | (⟨1, true⟩ : Space) ≤ x} where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, (mem_equator_iff x.val).mpr (by
    rcases x with ⟨⟨l, s⟩, hx⟩
    fin_cases l
    · rcases hx with h | h <;> cases h
    · exact show (1 : Fin 3) ≠ 0 by decide
    · exact show (2 : Fin 3) ≠ 0 by decide)⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

instance : ContractibleSpace (eqConeFalse : Set Equator) := by
  have : ContractibleSpace {x : Space | (⟨1, false⟩ : Space) ≤ x} :=
    contractibleSpace_of_exists_bot ⟨⟨1, false⟩, Or.inl rfl⟩ fun x ↦ x.property
  exact eqConeFalseHomeomorph.toHomotopyEquiv.contractibleSpace

instance : ContractibleSpace (eqConeTrue : Set Equator) := by
  have : ContractibleSpace {x : Space | (⟨1, true⟩ : Space) ≤ x} :=
    contractibleSpace_of_exists_bot ⟨⟨1, true⟩, Or.inl rfl⟩ fun x ↦ x.property
  exact eqConeTrueHomeomorph.toHomotopyEquiv.contractibleSpace

/-- The intersection `eqConeFalse ∩ eqConeTrue` consists of `(2, false)` and `(2, true)` with the
discrete topology, so it is homeomorphic to `Bool`. -/
def eqInterHomeomorphBool : (eqConeFalse ∩ eqConeTrue : Set Equator) ≃ₜ Bool where
  toFun x := x.val.val.side
  invFun b :=
    ⟨⟨⟨2, b⟩, (mem_equator_iff _).mpr (show (2 : Fin 3) ≠ 0 by decide)⟩,
      Or.inr (show (1 : Fin 3) < 2 by decide), Or.inr (show (1 : Fin 3) < 2 by decide)⟩
  left_inv x := by
    rcases x with ⟨⟨⟨l, s⟩, hx⟩, h1, h2⟩
    apply Subtype.ext
    apply Subtype.ext
    fin_cases l
    · rcases h1 with h | h <;> cases h
    · cases s
      · rcases h2 with h | h
        · cases h
        · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
      · rcases h1 with h | h
        · cases h
        · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
    · rfl
  right_inv _ := rfl
  continuous_toFun := by
    rw [continuous_def]
    intro U _
    have hopen (b : Bool) : IsOpen {x : Space | x = ⟨2, b⟩} := by
      rw [isOpen_iff]
      rintro x y hxy rfl
      rcases hxy with rfl | hlt
      · rfl
      · rcases y with ⟨l, s⟩
        fin_cases l
        · exact absurd hlt (show ¬ (2 : Fin 3) < 0 by decide)
        · exact absurd hlt (show ¬ (2 : Fin 3) < 1 by decide)
        · exact absurd hlt (show ¬ (2 : Fin 3) < 2 by decide)
    have hpre : (fun x : (eqConeFalse ∩ eqConeTrue : Set Equator) ↦ x.val.val.side) ⁻¹' U =
        (Subtype.val ∘ Subtype.val) ⁻¹' (⋃ b ∈ U, {x : Space | x = ⟨2, b⟩}) := by
      ext ⟨⟨⟨l, s⟩, hx⟩, h1, h2⟩
      have hl2 : l = 2 := by
        fin_cases l
        · rcases h1 with h | h <;> cases h
        · cases s
          · rcases h2 with h | h
            · cases h
            · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
          · rcases h1 with h | h
            · cases h
            · exact absurd h (show ¬ (1 : Fin 3) < 1 by decide)
        · rfl
      subst hl2
      simp only [Fin.isValue, mem_preimage, ofPred_eq_eq_singleton, preimage_iUnion, mem_iUnion,
          Function.comp_apply, mem_singleton_iff, Space.mk.injEq, true_and, exists_prop,
          exists_eq_right']
    rw [hpre]
    exact (isOpen_biUnion fun b _ ↦ hopen b).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)
  continuous_invFun := continuous_of_discreteTopology

/-- `H₁(Equator; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def equatorH1Equiv : SingularHomology ℤ Equator 1 ≃ₗ[ℤ] ℤ :=
  mayerVietorisH1OfBoolInter ℤ isOpen_eqConeFalse isOpen_eqConeTrue
    eqConeFalse_union_eqConeTrue eqInterHomeomorphBool.toHomotopyEquiv

/-- `Hₙ(Equator; ℤ) = 0` for all `n ≥ 2`. -/
theorem equatorHigherHomology_subsingleton {n : ℕ} (hn : 2 ≤ n) :
    Subsingleton (SingularHomology ℤ Equator n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hk : 1 ≤ k := by omega
  let e1 := mayerVietorisIsoOfContractibleCover ℤ isOpen_eqConeFalse isOpen_eqConeTrue
    eqConeFalse_union_eqConeTrue hk
  let e2 := homotopyEquivSingularHomologyEquiv ℤ eqInterHomeomorphBool.toHomotopyEquiv k
  have : Subsingleton (SingularHomology ℤ Bool k) :=
    totallyDisconnected_singularHomology_subsingleton ℤ hk
  exact (e1.trans e2).toEquiv.subsingleton

/-- `H₀(Space; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def h0Equiv : SingularHomology ℤ Space 0 ≃ₗ[ℤ] ℤ :=
  pathConnectedSingularHomologyZeroEquiv ℤ

/-- `H₁(Space; ℤ) = 0`. -/
theorem h1_subsingleton : Subsingleton (SingularHomology ℤ Space 1) :=
  mayerVietoris_trivial_H1_of_pathConnected_inter ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue

/-- `H₂(Space; ℤ) ≃ₗ[ℤ] ℤ`. -/
noncomputable def h2Equiv : SingularHomology ℤ Space 2 ≃ₗ[ℤ] ℤ :=
  (mayerVietorisIsoOfContractibleCover ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue (n := 1) le_rfl).trans equatorH1Equiv

/-- `Hₙ(Space; ℤ) = 0` for all `n ≥ 3`. -/
theorem hGe3_subsingleton {n : ℕ} (hn : 3 ≤ n) : Subsingleton (SingularHomology ℤ Space n) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  have hk : 2 ≤ k := by omega
  let e := mayerVietorisIsoOfContractibleCover ℤ isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue (by omega : 1 ≤ k)
  have : Subsingleton (SingularHomology ℤ Equator k) := equatorHigherHomology_subsingleton hk
  exact e.toEquiv.subsingleton

/-- McCord's six-point two-sphere is not acyclic (`H₂ ≅ ℤ ≠ 0`). -/
theorem not_acyclicSpace : ¬ AcyclicSpace Space := by
  intro h
  have : Subsingleton (SingularHomology ℤ Space 2) := h.vanish 2 (by omega)
  have h01 : (0 : ℤ) = 1 := by
    have := Subsingleton.elim (h2Equiv.symm 0) (h2Equiv.symm 1)
    exact h2Equiv.symm.injective this
  exact zero_ne_one h01

/-- McCord's six-point two-sphere has finitely generated total singular homology. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace Space where
  bounded := ⟨3, fun _ hn ↦ hGe3_subsingleton hn⟩
  fg n := by
    match n with
    | 0 => exact Module.Finite.equiv h0Equiv.symm
    | 1 =>
      have : Subsingleton (SingularHomology ℤ Space 1) := h1_subsingleton
      infer_instance
    | 2 => exact Module.Finite.equiv h2Equiv.symm
    | k + 3 =>
      have : Subsingleton (SingularHomology ℤ Space (k + 3)) := hGe3_subsingleton (by omega)
      infer_instance

/-- McCord's six-point two-sphere has torsion-free singular homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace Space where
  out n x k hk hkx := by
    match n with
    | 0 =>
      apply h0Equiv.injective
      have h : (k : ℤ) * h0Equiv x = 0 := by
        have := congrArg h0Equiv hkx
        simpa only [mul_eq_zero, Int.natCast_eq_zero, EmbeddingLike.map_eq_zero_iff, map_nsmul,
            Int.nsmul_eq_mul, map_zero] using this
      rcases mul_eq_zero.mp h with hk0 | hx0
      · exact absurd (Nat.cast_eq_zero.mp hk0) hk
      · simpa only [map_zero, EmbeddingLike.map_eq_zero_iff] using hx0
    | 1 =>
      have : Subsingleton (SingularHomology ℤ Space 1) := h1_subsingleton
      exact Subsingleton.elim x 0
    | 2 =>
      apply h2Equiv.injective
      have h : (k : ℤ) * h2Equiv x = 0 := by
        have := congrArg h2Equiv hkx
        simpa only [mul_eq_zero, Int.natCast_eq_zero, EmbeddingLike.map_eq_zero_iff, map_nsmul,
            Int.nsmul_eq_mul, map_zero] using this
      rcases mul_eq_zero.mp h with hk0 | hx0
      · exact absurd (Nat.cast_eq_zero.mp hk0) hk
      · simpa only [map_zero, EmbeddingLike.map_eq_zero_iff] using hx0
    | m + 3 =>
      have : Subsingleton (SingularHomology ℤ Space (m + 3)) := hGe3_subsingleton (by omega)
      exact Subsingleton.elim x 0

/-! ### Simple connectedness and non-asphericity -/

/-- Van Kampen for a cover by two contractible open sets with path-connected intersection. -/
theorem simplyConnectedSpace_of_contractible_open_cover {X : Type*} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    [ContractibleSpace (U : Set X)] [ContractibleSpace (V : Set X)]
    [hUV_pc : PathConnectedSpace (U ∩ V : Set X)] :
    SimplyConnectedSpace X := by
  classical
  obtain ⟨⟨x₀, hx₀U, hx₀V⟩⟩ := hUV_pc.nonempty
  have hchoose (x : X) : ∃ γ : Path x₀ x,
      (x ∈ U → range γ ⊆ U) ∧ (x ∈ V → range γ ⊆ V) := by
    by_cases hxu : x ∈ U
    · by_cases hxv : x ∈ V
      · obtain ⟨p⟩ := hUV_pc.joined ⟨x₀, hx₀U, hx₀V⟩ ⟨x, hxu, hxv⟩
        refine ⟨p.map continuous_subtypeVal, ?_, ?_⟩
        · rintro _ _ ⟨t, rfl⟩; exact (p t).property.1
        · rintro _ _ ⟨t, rfl⟩; exact (p t).property.2
      · obtain ⟨p⟩ := (inferInstance : PathConnectedSpace (U : Set X)).joined
          ⟨x₀, hx₀U⟩ ⟨x, hxu⟩
        refine ⟨p.map continuous_subtypeVal, ?_, fun h ↦ absurd h hxv⟩
        rintro _ _ ⟨t, rfl⟩; exact (p t).property
    · have hxv : x ∈ V := by
        have : x ∈ U ∪ V := hUV ▸ mem_univ x
        exact this.resolve_left hxu
      obtain ⟨p⟩ := (inferInstance : PathConnectedSpace (V : Set X)).joined
        ⟨x₀, hx₀V⟩ ⟨x, hxv⟩
      refine ⟨p.map continuous_subtypeVal, fun h ↦ absurd h hxu, ?_⟩
      rintro _ _ ⟨t, rfl⟩; exact (p t).property
  choose p hpU hpV using hchoose
  let arrow {a b : X} (γ : Path a b) :
      FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)
  have hbase {W : Set X} [ContractibleSpace (W : Set X)] {a b : X}
      (γ : Path a b) (haW : a ∈ W) (hbW : b ∈ W) (hγW : range γ ⊆ W)
      (hpaW : range (p a) ⊆ W) (hpbW : range (p b) ⊆ W) :
      arrow γ = arrow (p a).symm ≫ arrow (p b) := by
    have : SimplyConnectedSpace (W : Set X) := inferInstance
    let paW : Path (⟨x₀, hpaW ⟨0, (p a).source⟩⟩ : W) ⟨a, haW⟩ :=
      { toFun := fun t ↦ ⟨p a t, hpaW ⟨t, rfl⟩⟩
        continuous_toFun := (p a).continuous.subtype_mk _
        source' := Subtype.ext (p a).source
        target' := Subtype.ext (p a).target }
    let pbW : Path (⟨x₀, hpaW ⟨0, (p a).source⟩⟩ : W) ⟨b, hbW⟩ :=
      { toFun := fun t ↦ ⟨p b t, hpbW ⟨t, rfl⟩⟩
        continuous_toFun := (p b).continuous.subtype_mk _
        source' := Subtype.ext (p b).source
        target' := Subtype.ext (p b).target }
    let γW : Path (⟨a, haW⟩ : W) ⟨b, hbW⟩ :=
      { toFun := fun t ↦ ⟨γ t, hγW ⟨t, rfl⟩⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    have hhomW : (paW.trans γW).Homotopic pbW := SimplyConnectedSpace.paths_homotopic _ _
    have hhomX : ((p a).trans γ).Homotopic (p b) := by
      have h1 := hhomW.map ⟨Subtype.val, continuous_subtypeVal⟩
      have hmap_pa : paW.map continuous_subtypeVal = p a := by ext t; rfl
      have hmap_pb : pbW.map continuous_subtypeVal = p b := by ext t; rfl
      have hmap_γ : γW.map continuous_subtypeVal = γ := by ext t; rfl
      simpa only [ContinuousMap.coe_mk, Path.map_trans, hmap_pa, hmap_γ, hmap_pb] using h1
    have hcomp : arrow (p a) ≫ arrow γ = arrow (p b) :=
      Quotient.sound hhomX
    have hcancel : arrow (p a).symm ≫ arrow (p a) = 𝟙 (FundamentalGroupoid.mk a) :=
      Quotient.sound (Path.Homotopic.symm_trans (p a))
    calc
      arrow γ = 𝟙 (FundamentalGroupoid.mk a) ≫ arrow γ := (Category.id_comp _).symm
      _ = (arrow (p a).symm ≫ arrow (p a)) ≫ arrow γ := by rw [hcancel]
      _ = arrow (p a).symm ≫ (arrow (p a) ≫ arrow γ) := Category.assoc _ _ _
      _ = arrow (p a).symm ≫ arrow (p b) := by rw [hcomp]
  have hall : ∀ {x y : FundamentalGroupoid X} (f : x ⟶ y),
      f = arrow (p x.as).symm ≫ arrow (p y.as) := by
    let cov : Bool → Set X := fun b ↦ if b then V else U
    have hcov_open : ∀ b, IsOpen (cov b) := fun b ↦ by cases b <;> simpa [cov] using ‹_›
    have hcov_univ : (⋃ b, cov b) = univ := by
      ext z
      simp only [mem_iUnion, cov, mem_univ, iff_true]
      have hz : z ∈ U ∪ V := hUV ▸ mem_univ z
      rcases hz with hzU | hzV
      · exact ⟨false, hzU⟩
      · exact ⟨true, hzV⟩
    intro x y f
    refine FinitePoset.fundamentalGroupoid_openCover_induction cov hcov_open hcov_univ
      (fun {x y} f ↦ f = arrow (p x.as).symm ≫ arrow (p y.as)) ?_ ?_ ?_ f
    · intro x
      exact (Quotient.sound (Path.Homotopic.symm_trans (p x.as))).symm
    · intro x y z f g hf hg
      have hcancel : arrow (p y.as) ≫ arrow (p y.as).symm = 𝟙 (FundamentalGroupoid.mk x₀) :=
        Quotient.sound (Path.Homotopic.trans_symm (p y.as))
      rw [hf, hg, Category.assoc, ← Category.assoc (arrow (p y.as)), hcancel, Category.id_comp]
    · intro b a c γ hγ
      cases b
      · have hγU : range γ ⊆ U := hγ
        have haU : a ∈ U := hγU ⟨0, γ.source⟩
        have hcU : c ∈ U := hγU ⟨1, γ.target⟩
        exact hbase γ haU hcU hγU (hpU a haU) (hpU c hcU)
      · have hγV : range γ ⊆ V := hγ
        have haV : a ∈ V := hγV ⟨0, γ.source⟩
        have hcV : c ∈ V := hγV ⟨1, γ.target⟩
        exact hbase γ haV hcV hγV (hpV a haV) (hpV c hcV)
  have hpc : PathConnectedSpace X := ⟨⟨x₀⟩, fun x y ↦ ⟨(p x).symm.trans (p y)⟩⟩
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨hpc, fun a b ↦ ⟨fun q₁ q₂ ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ q₁ q₂ fun γ₁ γ₂ ↦ ?_
  have h1 : arrow γ₁ = arrow γ₂ := by
    rw [hall (arrow γ₁), hall (arrow γ₂)]
  exact h1

/-- McCord's six-point two-sphere is simply connected. -/
theorem simplyConnectedSpace : SimplyConnectedSpace Space :=
  simplyConnectedSpace_of_contractible_open_cover isOpen_coneFalse isOpen_coneTrue
    coneFalse_union_coneTrue

/-- McCord's six-point two-sphere is not aspherical (it is simply connected but not acyclic). -/
theorem not_asphericalSpace : ¬ AsphericalSpace Space := by
  intro hA
  have : SimplyConnectedSpace Space := simplyConnectedSpace
  exact not_acyclicSpace (TopologyByExample.acyclic_of_simplyConnected_aspherical hA)

/-! ### General-topology properties -/

/-- McCord's six-point two-sphere has cardinality `6 < 𝔠`. -/
theorem cardinality_lt_continuum : Cardinal.mk Space < Cardinal.continuum := by
  calc
    Cardinal.mk Space < Cardinal.aleph0 := Cardinal.lt_aleph0_of_finite Space
    _ < Cardinal.continuum := Cardinal.aleph0_lt_continuum

/-- McCord's six-point two-sphere has an isolated point, namely `(2, false)`. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨⟨2, false⟩, isOpen_iff.mpr ?_⟩
  rintro x y hxy rfl
  rcases hxy with rfl | hlt
  · rfl
  · rcases y with ⟨l, s⟩
    fin_cases l
    · exact absurd hlt (show ¬ (2 : Fin 3) < 0 by decide)
    · exact absurd hlt (show ¬ (2 : Fin 3) < 1 by decide)
    · exact absurd hlt (show ¬ (2 : Fin 3) < 2 by decide)

/-- McCord's six-point two-sphere is not `T₁`. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  have hopen2 : IsOpen ({(⟨2, false⟩ : Space)}ᶜ : Set Space) :=
    (isClosed_singleton).isOpen_compl
  have hmem2 : (⟨0, false⟩ : Space) ∈ ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := by
    simp only [Fin.isValue, mem_compl_iff, mem_singleton_iff, Space.mk.injEq, Fin.reduceEq,
        and_true, not_false_eq_true]
  exact isOpen_iff.mp hopen2 (Or.inr (by decide) : (⟨0, false⟩ : Space) ≤ ⟨2, false⟩) hmem2 rfl

/-- McCord's six-point two-sphere is a `k₂`-space (compactly generated), being finite and hence
first countable. -/
theorem compactlyGeneratedSpace : CompactlyGeneratedSpace Space := by
  have : FirstCountableTopology Space := by
    constructor
    intro x
    refine ⟨{Ici x}, Set.countable_singleton _, ?_⟩
    apply Filter.ext
    intro s
    rw [Filter.generate_singleton, Filter.mem_principal, mem_nhds_iff]
    constructor
    · rintro ⟨U, hUs, hUo, hxU⟩ y hy
      exact hUs (isOpen_iff.mp hUo hy hxU)
    · intro hsub
      exact ⟨Ici x, hsub, isOpen_iff.mpr (IsUpperSet.Ici x), self_mem_Ici⟩
  infer_instance

/-- McCord's six-point two-sphere is not a `k₃`-space: every Hausdorff subspace of a finite space
is discrete, so every subset passes the `k₃` closedness test, yet `Space` is not discrete. -/
theorem not_k3Space : ¬ CompactTests.KThree Space := by
  intro hk3
  have hclosed : IsClosed ({(⟨2, false⟩ : Space)} : Set Space) := by
    apply hk3.out
    intro K _ hK
    have : Finite K := Subtype.finite
    have : DiscreteTopology K := Finite.instDiscreteTopology
    exact isClosed_discrete _
  have hopen : IsOpen ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := hclosed.isOpen_compl
  have hmem : (⟨0, false⟩ : Space) ∈ ({(⟨2, false⟩ : Space)}ᶜ : Set Space) := by simp only [
      Fin.isValue, mem_compl_iff, mem_singleton_iff, Space.mk.injEq, Fin.reduceEq, and_true,
      not_false_eq_true]
  exact isOpen_iff.mp hopen (Or.inr (by decide) : (⟨0, false⟩ : Space) ≤ ⟨2, false⟩) hmem rfl

end TopologyByExample.McCordSixPointTwoSphere

end
end _Consolidated_008
