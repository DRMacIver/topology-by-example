/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameTorsion
public import TopologyByExample.Spaces.CWWildExtension
public import TopologyByExample.Spaces.CWWildAttach

/-!
# Fixed points at Euler characteristic zero with infinitely many orbits

Attach an oscillating cylinder at the common vertex of either of the two
wedges of Euler characteristic zero. The cylinder contracts relative to the
vertex. It has the fixed-point property and forces infinitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open CWComplexes Wild

attribute [local instance] positive_nonempty OscillatingCylinder.contractible
  OscillatingCylinder.cw OscillatingCylinder.compact

namespace Wedge.Based

variable (b : Based)

/-- The origin of the cylinder is a vertex. -/
theorem attach_cw : CWComplexSpace (Attach b.pt) := by
  obtain ⟨c, i, hi⟩ := cwVertex teeth_zero teeth_one
  unfold Attach origin
  rw [← hi]
  exact WedgeAt.cwComplexSpace_of_zeroCells b.cells c b.vertex i

/-- The compact contractible cylinder has the fixed-point property. -/
theorem attach_fixed (h : FixedPointProperty b.X) : FixedPointProperty (Attach b.pt) := by
  have : RationallyAcyclicSpace OscillatingCylinder := contractible_rationallyAcyclic
  exact PolishSpaces.wedgeAt_fixedPointProperty_iff.mpr
    ⟨h, cw_compact_rationallyAcyclic_fixedPointProperty⟩

/-- The infinite collection of orbits on the cylinder persists after attachment. -/
theorem attach_orbits (hs : SimplyConnectedSpace b.X) (hn : ¬HomogeneousSpace b.X) :
    ¬FinitelyManyOrbitsSpace (Attach b.pt) := by
  have : Nontrivial b.X := by
    by_contra h
    have := not_nontrivial_iff_subsingleton.mp h
    exact hn PolishSpaces.homogeneous_of_subsingleton
  exact infinite_of_no_cut_right oscillating_no_cut OscillatingCylinder.infinite_orbits

end Wedge.Based

namespace Oscillation

/-- Attach the cylinder to the five-summand wedge. -/
abbrev Space := Attach (Wedge.bouquet P).pt

theorem cw : CWComplexSpace Space := (Wedge.bouquet P).attach_cw

theorem compact : CompactSpace Space := attach_compact

theorem simple : SimplyConnectedSpace Space :=
  (attachEquiv (Wedge.bouquet P).pt).simplyConnectedSpace_iff.mpr zero_simple

attribute [local instance] simple

theorem nonempty : Nonempty Space := inferInstance

theorem connected : PreconnectedSpace Space := inferInstance

theorem fixed : FixedPointProperty Space := (Wedge.bouquet P).attach_fixed zero_fixed

theorem euler : EulerCharacteristicZeroSpace Space :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv (Wedge.bouquet P).pt)).mpr
    zero_euler

theorem free : TorsionFreeHomologySpace Space :=
  (torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv (Wedge.bouquet P).pt)).mpr
    zero_free

theorem noH : ¬AdmitsHSpaceStructure Space := (Wedge.bouquet P).wedge_noH origin zero_noH

theorem orbits : ¬FinitelyManyOrbitsSpace Space :=
  (Wedge.bouquet P).attach_orbits zero_simple zero_nonhomogeneous

end Oscillation

namespace TorsionOscillation

/-- The six summands with their common vertex. -/
abbrev base := (Wedge.bouquet P).join Torsion.suspension

/-- Attach the cylinder to the six-summand wedge. -/
abbrev Space := Attach base.pt

theorem cw : CWComplexSpace Space := base.attach_cw

theorem compact : CompactSpace Space := attach_compact

theorem simple : SimplyConnectedSpace Space :=
  (attachEquiv base.pt).simplyConnectedSpace_iff.mpr Torsion.simple

attribute [local instance] simple

theorem nonempty : Nonempty Space := inferInstance

theorem connected : PreconnectedSpace Space := inferInstance

theorem fixed : FixedPointProperty Space := base.attach_fixed Torsion.fixed

theorem euler : EulerCharacteristicZeroSpace Space :=
  (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (attachEquiv base.pt)).mpr Torsion.euler

theorem torsion : ¬TorsionFreeHomologySpace Space :=
  fun h ↦ Torsion.torsion
    ((torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv base.pt)).mp h)

theorem noH : ¬AdmitsHSpaceStructure Space := base.wedge_noH origin Torsion.noH

theorem orbits : ¬FinitelyManyOrbitsSpace Space :=
  base.attach_orbits Torsion.simple Torsion.nonhomogeneous

end TorsionOscillation

end TopologyByExample.CWFrame
