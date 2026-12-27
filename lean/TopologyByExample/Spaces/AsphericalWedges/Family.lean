/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AsphericalWedges.Models
public import TopologyByExample.Spaces.AsphericalWedges.Core
import TopologyByExample.Theorems.CWTorus
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Compact aspherical fixed-point spaces of Euler characteristic zero

Balance the aspherical replacements of the four-square complex and four
suspensions of the complex projective plane. A rationally acyclic
aspherical attachment can introduce torsion in first or higher homology.
An independent contractible attachment varies the homeomorphism orbits.
Every fundamental group is infinite, nonabelian and torsion-free.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AsphericalWedges

open CWComplexes

/-- Three options for integral homology. -/
inductive Choice
  /-- Keep just the five summands of the balanced wedge. -/
  | bare
  /-- Add the aspherical replacement of the real projective plane. -/
  | plane
  /-- Add the aspherical replacement of the suspended real projective plane. -/
  | suspended
  deriving DecidableEq

/-- The wedge before the optional oscillating attachment. -/
def core : (m : Choice) → Core (decide (m ≠ .plane)) (decide (m = .bare))
  | .bare => Core.balance positive negative
  | .plane => (Core.balance positive negative).add plane
  | .suspended => (Core.balance positive negative).add suspension

variable (m : Choice) (o : Bool)

/-- The space obtained by adjoining the oscillating cylinder if the orbit flag is false. -/
def Space := ((core m).variant o).X

instance : TopologicalSpace (Space m o) := ((core m).variant o).top

/-- The common vertex is present in every example. -/
theorem nonempty : Nonempty (Space m o) := ((core m).variant o).nonempty

/-- The wedge carries a CW structure. -/
theorem cw : CWComplexSpace (Space m o) := ((core m).variant o).cw

/-- The finite wedge is compact. -/
theorem compact : CompactSpace (Space m o) := ((core m).variant o).compact

/-- The wedge is connected. -/
theorem connected : PreconnectedSpace (Space m o) := ((core m).variant o).connected

/-- The wedge remains aspherical. -/
theorem aspherical : AsphericalSpace (Space m o) := ((core m).variant o).aspherical

/-- Every continuous self-map has a fixed point. -/
theorem fixed : FixedPointProperty (Space m o) := ((core m).variant o).fixed

/-- Euler characteristic vanishes independently of the two choices. -/
theorem euler : EulerCharacteristicZeroSpace (Space m o) := ((core m).variant o).euler

/-- None of the spaces is homogeneous. -/
theorem nonhomogeneous : ¬HomogeneousSpace (Space m o) := ((core m).variant o).nonhomogeneous

/-- The first summand obstructs a multiplication with homotopy unit. -/
theorem noH : ¬AdmitsHSpaceStructure (Space m o) := ((core m).variant o).noH

/-- The orbit flag detects finiteness of the set of homeomorphism orbits. -/
theorem orbits : FinitelyManyOrbitsSpace (Space m o) ↔ o := ((core m).variant o).orbits

/-- The unsuspended plane option alone gives nonzero first homology. -/
theorem first : TrivialFirstHomologySpace (Space m o) ↔ m ≠ .plane :=
  ((core m).variant o).first.trans decide_eq_true_iff

/-- Torsion occurs exactly when an additional rationally acyclic summand is used. -/
theorem free : TorsionFreeHomologySpace (Space m o) ↔ m = .bare :=
  ((core m).variant o).free.trans decide_eq_true_iff

attribute [local instance] cw compact connected aspherical nonempty

/-- Torsion in integral homology never comes from torsion in the fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace (Space m o) :=
  cw_compact_connected_aspherical_torsionFree

/-- An abelian fundamental group would give a multiplication with homotopy unit. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace (Space m o) := by
  intro _
  exact noH m o (cw_abelian_aspherical_hSpace fun _ ↦
    nonhomogeneous m o PolishSpaces.homogeneous_of_subsingleton)

/-- A finite torsion-free fundamental group would be trivial. -/
theorem infinite : ¬FiniteFundamentalGroupSpace (Space m o) := by
  intro _
  have := torsionFree m o
  have : PathConnectedSpace (Space m o) := cw_connected_nonempty_pathConnected
  have : SimplyConnectedSpace (Space m o) := pathConnected_finite_torsionFree_simplyConnected
  exact nonabelian m o simplyConnected_abelianFundamentalGroup

end TopologyByExample.AsphericalWedges
