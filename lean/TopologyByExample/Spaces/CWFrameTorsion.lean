/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameZero
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Theorems.SparseTwin030

/-!
# A fixed-point complex with Euler characteristic zero and integral torsion

At the common vertex of the four-square complex and four suspended complex
projective planes, attach a suspended real projective plane. The last summand
is rationally acyclic and contributes torsion to integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame.Torsion

open CWComplexes CWManifolds

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous realProjectivePlane_cwComplexSpace
  positive_nonempty SuspendedPlane.cwComplexSpace SuspendedPlane.simply SuspendedPlane.rational

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

/-- Use the lower pole of the suspension as the vertex for the attachment. -/
def suspension : Wedge.Based :=
  let _ := realProjectivePlane_cwComplexSpace.cw.some
  { X := SuspendedPlane
    t2 := SuspendedPlane.cwComplexSpace.t2
    compact := SuspendedPlane.compact
    cells := CWSuspension.cells (X := RealProjectivePlane)
    vertex := ⟨false⟩
    U := CWSuspension.away 1
    opened := CWSuspension.open_away 1
    mem := CWSuspension.bottom_mem_away (Classical.arbitrary RealProjectivePlane)
    contraction := CWSuspension.coneContraction (Classical.arbitrary RealProjectivePlane)
    stab := SuspensionSpheres.suspension_finiteStabilizerOrbits _ }

/-- The six summands have a common vertex. -/
abbrev Space := ((Wedge.bouquet P).join suspension).X

/-- The gluing identifies two zero-cells. -/
theorem cw : CWComplexSpace Space := ((Wedge.bouquet P).join suspension).cw

/-- The wedge is a quotient of a finite sum of compact spaces. -/
theorem compact : CompactSpace Space := ((Wedge.bouquet P).join suspension).compact

/-- The open cones at the poles give contracting neighbourhoods for van Kampen. -/
theorem simple : SimplyConnectedSpace Space :=
  (Wedge.bouquet P).join_simple suspension zero_simple SuspendedPlane.simply

attribute [local instance] simple

/-- The common vertex belongs to the space. -/
theorem nonempty : Nonempty Space := inferInstance

/-- All six summands are path connected. -/
theorem connected : PreconnectedSpace Space := inferInstance

/-- Attaching a rationally acyclic summand at one point preserves Euler characteristic. -/
theorem euler : EulerCharacteristicZeroSpace Space := by
  have := zero_cw
  have := zero_compact
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all ZeroSpace
  obtain rfl := (HasEulerOver.zero_iff (hz ℚ)).mp zero_euler
  have hs : HasEuler SuspendedPlane 1 := HasEulerOver.of_acyclic
  exact HasEulerOver.euler_zero ((Wedge.bouquet P).join_euler suspension (hz ℚ) hs)

/-- Both sides of the wedge have the fixed-point property. -/
theorem fixed : FixedPointProperty Space :=
  (Wedge.bouquet P).join_fpp suspension zero_fixed
    (cw_compact_rationallyAcyclic_fixedPointProperty (X := SuspendedPlane))

/-- The retraction onto the last summand splits the inclusion on integral homology. -/
theorem torsion : ¬TorsionFreeHomologySpace Space := by
  let i : C(SuspendedPlane, Space) := ⟨WedgeAt.inr, WedgeAt.continuous_inr⟩
  let r : C(Space, SuspendedPlane) := ⟨WedgeAt.retractRight, WedgeAt.continuous_retractRight⟩
  exact fun h ↦ SuspendedPlane.torsion
    (torsionFreeHomology_of_retract i r WedgeAt.retractRight_inr h)

/-- The original five-summand wedge would inherit a multiplication. -/
theorem noH : ¬AdmitsHSpaceStructure Space :=
  (Wedge.bouquet P).join_noH suspension (inferInstanceAs (PathConnectedSpace SuspendedPlane))
    zero_noH

/-- The stabilizer of the common vertex already has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace Space :=
  ((Wedge.bouquet P).join suspension).stab.finitelyManyOrbits

/-- The common vertex is a cut point of this nontrivial continuum. -/
theorem nonhomogeneous : ¬HomogeneousSpace Space := by
  have : Nontrivial (Wedge.bouquet P).X := by
    by_contra h
    have := not_nontrivial_iff_subsingleton.mp h
    exact zero_nonhomogeneous PolishSpaces.homogeneous_of_subsingleton
  have : Nontrivial suspension.X := by
    by_contra h
    have : Subsingleton SuspendedPlane := not_nontrivial_iff_subsingleton.mp h
    exact SuspendedPlane.nonhomogeneous PolishSpaces.homogeneous_of_subsingleton
  exact (Wedge.bouquet P).join_nonhomogeneous suspension connected

end TopologyByExample.CWFrame.Torsion
