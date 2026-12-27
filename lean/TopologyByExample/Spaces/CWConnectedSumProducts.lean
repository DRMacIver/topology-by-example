/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LefschetzCompression
public import TopologyByExample.Spaces.CWConnectedSum
public import TopologyByExample.Spaces.CWDihedralCells
public import TopologyByExample.Spaces.CWDihedralRational
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Changing the fundamental group of the connected sum by multiplication

A rationally acyclic factor leaves the five rational homology groups
unchanged. The projected circle rotation still has no fixed point. Use
the real projective plane and the dihedral bundle to introduce torsion
into the fundamental group, with or without retaining commutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWConnectedSum.Projective

open CWComplexes CWManifolds

attribute [local instance] isCompact cw
  RealProjectivePlane.compactSpace realProjectivePlane_cwComplexSpace
  realProjectivePlane_rationallyAcyclic CWDihedral.cw CWDihedral.compact CWDihedral.rational

/-- The connected sum times a rationally acyclic compact CW complex has
the homeomorphism fixed-point property. -/
theorem product_fixed (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : HomeomorphismFixedPointProperty (M × Y) :=
  homeomorphismFixedPoint_prod_of_odd_euler (euler ℚ) odd_one (rank_le ℚ)

/-- The first coordinate alone rules out the fixed-point property. -/
theorem product_noFixedPoint (Y : Type) [TopologicalSpace Y] : ¬FixedPointProperty (M × Y) :=
  PolishSpaces.prod_not_fixedPointProperty_of_left noFixedPoint

/-- The real projective plane gives an abelian fundamental group with torsion. -/
theorem plane_fixed : HomeomorphismFixedPointProperty (M × RealProjectivePlane) :=
  product_fixed _

/-- A fixed-point-free self-map in the projective plane case. -/
theorem plane_noFixedPoint : ¬FixedPointProperty (M × RealProjectivePlane) :=
  product_noFixedPoint _

/-- The dihedral bundle gives a nonabelian fundamental group with torsion. -/
theorem dihedral_fixed : HomeomorphismFixedPointProperty (M × CWDihedral.B) :=
  product_fixed _

/-- A fixed-point-free self-map in the dihedral case. -/
theorem dihedral_noFixedPoint : ¬FixedPointProperty (M × CWDihedral.B) :=
  product_noFixedPoint _

end TopologyByExample.CWConnectedSum.Projective
