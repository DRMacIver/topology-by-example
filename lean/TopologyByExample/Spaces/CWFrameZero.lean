/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameWedge
public import TopologyByExample.Spaces.CWFrameFixed
public import TopologyByExample.Theorems.CWHopf

/-!
# A compact connected CW complex with fixed points and Euler characteristic zero

Take the wedge of the four-square complex with four copies of the
suspension of the complex projective plane. A wedge of fixed-point
spaces has the fixed-point property. Each suspension lowers the Euler
characteristic by two, cancelling the initial eight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame

open CWComplexes

attribute [local instance] positive_nonempty positive_compact positive_cw positive_simple

/-- Attach the four suspensions at a vertex of the order complex. -/
abbrev ZeroSpace := Wedge.Space P

/-- The finite wedge is a CW complex. -/
theorem zero_cw : CWComplexSpace ZeroSpace := Wedge.cw P

/-- All five summands are compact. -/
theorem zero_compact : CompactSpace ZeroSpace := Wedge.compact P

/-- Simple connectivity is preserved by the four attachments. -/
theorem zero_simple : SimplyConnectedSpace ZeroSpace := Wedge.simple P positive_simple

attribute [local instance] zero_simple

/-- The complex contains its wedge point. -/
theorem zero_nonempty : Nonempty ZeroSpace := inferInstance

/-- Every summand is connected. -/
theorem zero_connected : PreconnectedSpace ZeroSpace := inferInstance

/-- The Euler characteristics cancel after accounting for the common vertex. -/
theorem zero_euler : EulerCharacteristicZeroSpace ZeroSpace := Wedge.euler P positive_id

/-- Every continuous self-map fixes a point. -/
theorem zero_fixed : FixedPointProperty ZeroSpace := Wedge.fpp P positive_fixed

/-- Integral homology has no torsion. -/
theorem zero_free : TorsionFreeHomologySpace ZeroSpace := Wedge.homology P positive_free

/-- The wedge vertex is a cut point. -/
theorem zero_nonhomogeneous : ¬HomogeneousSpace ZeroSpace :=
  Wedge.nonhomogeneous P positive_simple

/-- Even the stabilizer of the wedge point has only finitely many orbits. -/
theorem zero_orbits : FinitelyManyOrbitsSpace ZeroSpace := Wedge.orbits P

/-- The first summand is a retract with nonzero Euler characteristic
and nontrivial positive-degree rational homology. -/
theorem zero_noH : ¬AdmitsHSpaceStructure ZeroSpace := by
  apply Wedge.noH P
  intro _
  exact positive_nonzero
    (cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero positive_not_rational)

end TopologyByExample.CWFrame
