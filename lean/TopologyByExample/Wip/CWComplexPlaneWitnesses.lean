/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.ComplexPlane
public import TopologyByExample.Theorems.TinyBundle069
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Spaces.CWWildAttach

/-!
# The complex projective plane, with an attached arc and with an oscillating cylinder

The complex projective plane is a compact, simply connected, homogeneous CW-complex with the
fixed-point property. Attaching an arc at a vertex, or the oscillating mapping cylinder at a
vertex, keeps the homotopy type and the fixed-point property (the arc and the cylinder are
contractible compact CW-complexes, hence have the fixed-point property, and a wedge has it when
both summands do). The plane has no cut points, so every homeomorphism of either wedge fixes the
wedge point; the arc leaves finitely many homeomorphism orbits, the cylinder infinitely many.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ComplexPlaneWitnesses

open CWComplexes ComplexPlane Wild GraphStick

attribute [local instance] plane_t2 plane_compact plane_path plane_cw plane_homogeneous

attribute [local instance] plane_nontrivial

/-- Removing a point leaves the complex projective plane connected. -/
theorem punctured (p : Plane) : IsPreconnected ({p}ᶜ : Set Plane) := homogeneous_noCut p

/-- The oscillating mapping cylinder has the fixed-point property: it is a contractible compact
CW-complex. -/
theorem cylinder_fixedPoint : FixedPointProperty OscillatingCylinder := by
  have := OscillatingCylinder.cw
  have := OscillatingCylinder.compact
  have := OscillatingCylinder.contractible
  have : RationallyAcyclicSpace OscillatingCylinder := contractible_rationallyAcyclic
  exact cw_compact_rationallyAcyclic_fixedPointProperty

/-! ### The plane with an attached arc -/

/-- The complex projective plane with an arc attached at a vertex. -/
abbrev PlaneStick := CWStick Plane (point Plane)

namespace PlaneStick

/-- The attached interval supplies a vertex and an edge. -/
theorem cw : CWComplexSpace PlaneStick := point_cw _

/-- Both summands are compact. -/
theorem compact : CompactSpace PlaneStick := cwStick_compactSpace

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace PlaneStick :=
  (cwStick_connectedSpace (x₀ := point Plane)).toPreconnectedSpace

/-- The plane is simply connected. -/
theorem simply : SimplyConnectedSpace PlaneStick :=
  cwStick_simplyConnected_iff.mpr plane_simplyConnected

/-- The plane is a retract with nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace PlaneStick :=
  fun h ↦ plane_not_aspherical (cwStick_aspherical_iff.mp h)

/-- A multiplication would induce one on the compact homogeneous plane. -/
theorem hspace : ¬AdmitsHSpaceStructure PlaneStick :=
  fun h ↦ plane_not_hSpace (cwStick_hSpace_imp h)

/-- The rational homology is that of the plane. -/
theorem rational : ¬RationallyAcyclicSpace PlaneStick :=
  fun h ↦ plane_not_acyclic (cwStick_rationallyAcyclic_iff.mp h)

/-- The integral homology is that of the plane. -/
theorem homology : TorsionFreeHomologySpace PlaneStick :=
  cwStick_torsionFreeHomology_iff.mpr plane_torsionFreeHomology

/-- The Euler characteristic is that of the plane. -/
theorem euler : ¬EulerCharacteristicZeroSpace PlaneStick :=
  fun h ↦ plane_not_euler_zero (cwStick_eulerCharacteristicZero_iff.mp h)

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty PlaneStick :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨plane_fixedPoint, PolishSpaces.unitInterval_fixedPointProperty⟩

/-- Every homeomorphism fixes the attaching point, so none takes it to the free end. -/
theorem nonhomogeneous : ¬HomogeneousSpace PlaneStick :=
  cwStick_not_homogeneous (punctured _)

/-- The stabilizer of a point of the homogeneous plane is transitive on the other points. -/
theorem orbits : FinitelyManyOrbitsSpace PlaneStick :=
  (finiteStabilizerOrbits_of_homogeneous (point Plane)).stick

end PlaneStick

/-! ### The plane with an oscillating cylinder -/

/-- The complex projective plane with an oscillating mapping cylinder attached at a vertex. -/
abbrev PlaneOsc := Attach (point Plane)

namespace PlaneOsc

/-- The attachment identifies two vertices. -/
theorem cw : CWComplexSpace PlaneOsc := attach_cw

/-- Both summands are compact. -/
theorem compact : CompactSpace PlaneOsc := attach_compact

/-- Both summands are connected. -/
theorem connected : PreconnectedSpace PlaneOsc := attach_connected

/-- The cylinder contributes infinitely many orbits. -/
theorem orbits : ¬FinitelyManyOrbitsSpace PlaneOsc := attach_infinite punctured

/-- Every homeomorphism fixes the gluing point. -/
theorem hfpp : HomeomorphismFixedPointProperty PlaneOsc := attach_hfpp punctured

/-- Both summands have the fixed-point property. -/
theorem fpp : FixedPointProperty PlaneOsc :=
  PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr ⟨plane_fixedPoint, cylinder_fixedPoint⟩

/-- The plane is simply connected. -/
theorem simply : SimplyConnectedSpace PlaneOsc := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact plane_simplyConnected

/-- The plane has nontrivial higher homotopy. -/
theorem asph : ¬AsphericalSpace PlaneOsc := by
  rw [asphericalSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact plane_not_aspherical

/-- A multiplication would induce one on the compact homogeneous plane. -/
theorem hspace : ¬AdmitsHSpaceStructure PlaneOsc := attach_noHSpace plane_not_hSpace

/-- The rational homology is that of the plane. -/
theorem rational : ¬RationallyAcyclicSpace PlaneOsc := by
  rw [rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact plane_not_acyclic

/-- The integral homology is that of the plane. -/
theorem homology : TorsionFreeHomologySpace PlaneOsc := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact plane_torsionFreeHomology

/-- The Euler characteristic is that of the plane. -/
theorem euler : ¬EulerCharacteristicZeroSpace PlaneOsc := by
  rw [eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact plane_not_euler_zero

end PlaneOsc

end TopologyByExample.ComplexPlaneWitnesses
